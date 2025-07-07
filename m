From: "cydiralis" <cydiralis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grayjay: Always pulls in v4, even though v7 is meant to be packaged
Date: Mon, 07 Jul 2025 10:41:58 +0000
Message-ID: <423168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423168
X-GitHub-Login: cydiralis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

installing grayjay (either as a systempackage, or a home manager package) seems to always pull in v4 of the package. The nix store path eludes to it being v7, but when i check the info, it shows that it is v4.

### Steps to reproduce

add grayjay as a systempackage (or home package, when using on a system with home manager, happens on both)

launch

observe it is v4 instead of v7

### Expected behaviour

should be v7

### Screenshots

![Image](https://github.com/user-attachments/assets/5a5b8b77-7520-4c33-8816-8ee39d549db0)

### Relevant log output
```console
[alyx@absolution:~]$ Grayjay 
[2025-07-07 11:38:29.426] [INFO] [Program] AppContext.BaseDirectory: /nix/store/dq8acaya7czg86jgwhslc48kcbvf82jf-grayjay-7/lib/grayjay/
[2025-07-07 11:38:29.484] [INFO] [Program] Base Directory: /home/alyx/.local/share/Grayjay
[2025-07-07 11:38:29.485] [INFO] [Program] Temporary Directory: /home/alyx/.local/share/Grayjay/temp_files
Failed to initialize log file: Read-only file system : '/nix/store/dq8acaya7czg86jgwhslc48kcbvf82jf-grayjay-7/lib/grayjay/log.txt'
[2025-07-07 11:38:29.494] [INFO] [ManagedThreadPool] New threadpool created (16)
[2025-07-07 11:38:29.500] [INFO] [ManagedThreadPool] New threadpool created (4)
[2025-07-07 11:38:29.504] [INFO] [Program] Log Level: Warning
[2025-07-07 11:38:29.504] [INFO] [Program] Log file path: /home/alyx/.local/share/Grayjay/log.txt
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()
[2025-07-07 11:38:30.597] [WARNING] [StatePlatform] StatePlatform Initialize
[2025-07-07 11:38:31.991] [WARNING] [StateDownloads] Found 0 redundant downloaded files, deleting
[2025-07-07 11:38:32.321] [WARNING] [StateTelemetry] Failed to submit launch telemtry
[2025-07-07 11:38:32.726] [ERROR] [Program] Failed to check updates
Exception: An error occurred trying to start process '/nix/store/dq8acaya7czg86jgwhslc48kcbvf82jf-grayjay-7/lib/grayjay/FUTO.Updater.Client' with working directory '/nix/store/dq8acaya7czg86jgwhslc48kcbvf82jf-grayjay-7/lib/grayjay'. Permission denied
Stack Trace:    at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at System.Diagnostics.Process.Start(ProcessStartInfo startInfo)
   at Grayjay.ClientServer.Updater.HasUpdate()
   at Grayjay.Desktop.Program.<>c__DisplayClass13_0.<EntryPoint>b__11()
```
### Additional context

_No response_

### System metadata

[alyx@absolution:~]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/alyx/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/alyx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/alyx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alyx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3j073h93daccd3sk5nvm241sdpnd1aqz-lix-2.91.3/share`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@samfundev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423168
