From: "fischman" <fischman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xss-lock: fails to start due to systemd configuration not awaiting X server availability
Date: Tue, 28 Jan 2025 18:04:46 +0000
Message-ID: <377600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377600
X-GitHub-Login: fischman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Usually after logging in to GDM I find xss-lock not running; starting it manually works fine.
Logs (and inspecting the generated xss-lock.service file) suggest that the issue is that xss-lock is launched before the X server is available during startup.


### Steps to reproduce

1. Log in at Gnome Display Manager (with an X11 session configured)
2. Expect: xss-lock is running. Observed: it is not:
    ```
    $ systemctl status --user xss-lock.service
    ○ xss-lock.service - XSS Lock Daemon
         Loaded: loaded (/etc/systemd/user/xss-lock.service; enabled; preset: ignored)
         Active: inactive (dead)
    ```
3. Starting it manually works fine:
    ```
    $ systemctl start --user xss-lock.service
    $ systemctl status --user xss-lock.service
    2025-01-28T09:30:41.000775481-08:00
    ● xss-lock.service - XSS Lock Daemon
         Loaded: loaded (/etc/systemd/user/xss-lock.service; enabled; preset: ignored)
         Active: active (running) since Tue 2025-01-28 09:27:39 PST; 3min 2s ago
     Invocation: 463aae39342245c484ff11bbb7f6b7ed
       Main PID: 504023 (xss-lock)
          Tasks: 4 (limit: 76870)
         Memory: 1.2M (peak: 5.6M)
            CPU: 59ms
         CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/xss-lock.service
                 └─504023 /nix/store/r1pgr5rkdkm0bnjjki1iwc7xhsm05wzn-xss-lock-unstable-2018-05-31/bin/xss-lock --session 2 -- env XSECURELOCK_PAM_SERVICE=xlock /nix/store/5r652ry7zdzqi5wgl4fw>
    
    Jan 28 09:27:39 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:27:46 framework authproto_pam[504128]: pam_unix(xlock:account): setuid failed: Operation not permitted
    Jan 28 09:27:46 framework xss-lock[504083]: 2025-01-28T17:27:46Z 504083 xsecurelock: Got non-fatal X11 error: BadWindow (invalid Window parameter).
    Jan 28 09:27:46 framework xss-lock[504083]: 2025-01-28T17:27:46Z 504083 xsecurelock: Got non-fatal X11 error: BadWindow (invalid Window parameter).
    Jan 28 09:27:46 framework xss-lock[504083]: 2025-01-28T17:27:46Z 504083 xsecurelock: Got non-fatal X11 error: BadWindow (invalid Window parameter).
    ```
    (the warnings in the logs seem to be harmless, and xss-lock works flawlessly for the remainder of the graphical session).

4. Sign out of the graphical session and sign back in and see the logs show the issue:
    ```
    Jan 28 09:47:20 framework xss-lock[504023]: X connection lost; exiting.
    Jan 28 09:47:20 framework systemd-coredump[512996]: [🡕] Process 504023 (xss-lock) of user 1000 dumped core.
    
                                                        Module libXdmcp.so.6 without build-id.
                                                        Module libXau.so.6 without build-id.
                                                        Module libpcre2-8.so.0 without build-id.
                                                        Module libffi.so.8 without build-id.
                                                        Module libselinux.so.1 without build-id.
                                                        Module libz.so.1 without build-id.
                                                        Module libxcb-screensaver.so.0 without build-id.
                                                        Module libxcb.so.1 without build-id.
                                                        Module libxcb-util.so.1 without build-id.
                                                        Module xss-lock without build-id.
                                                        Stack trace of thread 504023:
                                                        #0  0x00007f096bf16469 g_logv (libglib-2.0.so.0 + 0x6b469)
                                                        #1  0x00007f096bf166ff g_log (libglib-2.0.so.0 + 0x6b6ff)
                                                        #2  0x0000000000404695 screensaver_event_cb (xss-lock + 0x4695)
                                                        #3  0x0000000000404a7d xcb_event_dispatch (xss-lock + 0x4a7d)
                                                        #4  0x00007f096bf0b571 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x60571)
                                                        #5  0x00007f096bf0d6b0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x626b0)
                                                        #6  0x00007f096bf0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                        #7  0x000000000040392e main (xss-lock + 0x392e)
                                                        #8  0x00007f096bcdc27e __libc_start_call_main (libc.so.6 + 0x2a27e)
                                                        #9  0x00007f096bcdc339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
                                                        #10 0x0000000000403a85 _start (xss-lock + 0x3a85)
    
                                                        Stack trace of thread 504039:
                                                        #0  0x00007f096bdc013d syscall (libc.so.6 + 0x10e13d)
                                                        #1  0x00007f096bf3d760 g_cond_wait (libglib-2.0.so.0 + 0x92760)
                                                        #2  0x00007f096bed470b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2970b)
                                                        #3  0x00007f096bf3e1b2 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x931b2)
                                                        #4  0x00007f096bf3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                        #5  0x00007f096bd42d02 start_thread (libc.so.6 + 0x90d02)
                                                        #6  0x00007f096bdc23ac __clone3 (libc.so.6 + 0x1103ac)
    
                                                        Stack trace of thread 504042:
                                                        #0  0x00007f096bdb46b6 ppoll (libc.so.6 + 0x1026b6)
                                                        #1  0x00007f096bf0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                        #2  0x00007f096bf0e0df g_main_loop_run (libglib-2.0.so.0 + 0x630df)
                                                        #3  0x00007f096c1331a6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1331a6)
                                                        #4  0x00007f096bf3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                        #5  0x00007f096bd42d02 start_thread (libc.so.6 + 0x90d02)
                                                        #6  0x00007f096bdc23ac __clone3 (libc.so.6 + 0x1103ac)
    
                                                        Stack trace of thread 504040:
                                                        #0  0x00007f096bdb46b6 ppoll (libc.so.6 + 0x1026b6)
                                                        #1  0x00007f096bf0d763 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x62763)
                                                        #2  0x00007f096bf0de9c g_main_context_iteration (libglib-2.0.so.0 + 0x62e9c)
                                                        #3  0x00007f096bf0def1 glib_worker_main (libglib-2.0.so.0 + 0x62ef1)
                                                        #4  0x00007f096bf3debe g_thread_proxy (libglib-2.0.so.0 + 0x92ebe)
                                                        #5  0x00007f096bd42d02 start_thread (libc.so.6 + 0x90d02)
                                                        #6  0x00007f096bdc23ac __clone3 (libc.so.6 + 0x1103ac)
                                                        ELF object binary architecture: AMD x86-64
    Jan 28 09:47:20 framework systemd[2830]: xss-lock.service: Main process exited, code=dumped, status=5/TRAP
    Jan 28 09:47:20 framework systemd[2830]: xss-lock.service: Failed with result 'core-dump'.
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 1.
    Jan 28 09:47:21 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:47:21 framework xss-lock[513099]: Connecting to X server failed
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Main process exited, code=exited, status=1/FAILURE
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 2.
    Jan 28 09:47:21 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:47:21 framework xss-lock[513103]: Connecting to X server failed
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Main process exited, code=exited, status=1/FAILURE
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 3.
    Jan 28 09:47:21 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:47:21 framework xss-lock[513105]: Connecting to X server failed
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Main process exited, code=exited, status=1/FAILURE
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 4.
    Jan 28 09:47:21 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:47:21 framework xss-lock[513107]: Connecting to X server failed
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Main process exited, code=exited, status=1/FAILURE
    Jan 28 09:47:21 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 5.
    Jan 28 09:47:22 framework systemd[2830]: Started XSS Lock Daemon.
    Jan 28 09:47:22 framework xss-lock[513119]: Connecting to X server failed
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Main process exited, code=exited, status=1/FAILURE
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Scheduled restart job, restart counter is at 6.
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Start request repeated too quickly.
    Jan 28 09:47:22 framework systemd[2830]: xss-lock.service: Failed with result 'exit-code'.
    Jan 28 09:47:22 framework systemd[2830]: Failed to start XSS Lock Daemon.
    Jan 28 09:48:11 framework systemd[2830]: Started XSS Lock Daemon.
    ```
  (the `X connection lost; exiting.` in the first line above is me terminating the graphical session, the subsequent failures to restart are due to the X server being gone, and the final successful `Started XSS Lock Daemon.` is due to me manually starting xss-lock again)

### Expected behaviour

xss-lock should always be started automatically on graphical login

### Screenshots

n/a

### Relevant log output
See above.

### Additional context

I configure xss-lock in my configuration.nix file with:
```
  programs.xss-lock = {
    enable = true;
    lockerCommand = "env XSECURELOCK_PAM_SERVICE=xlock ${pkgs.xsecurelock}/bin/xsecurelock";
  };
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713719.4e96537f163f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers

@malyn @offlinehacker 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377600
