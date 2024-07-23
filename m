From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soft-serve systemd service cannot bind to ssh port 22
Date: Tue, 23 Jul 2024 11:45:26 +0000
Message-ID: <329384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329384
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Soft-serve is a git server that primarily uses ssh for communication. While this can be done on a random port, ssh's default is 22, which is a privileged port, so it's not unreasonable to want to do that.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set ``services.soft-serve.settings.ssh.listen_addr = ":22";``
2.  the resulting systemd service will not be able to bind to port 22.

### Expected behavior
It should be able to bind to port 22.

### Screenshots
```
Jul 23 12:39:46 nixos-thinkcentre-tiny soft[2873234]: Error: listen tcp :22: bind: permission denied
Jul 23 12:39:46 nixos-thinkcentre-tiny systemd[1]: soft-serve.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit soft-serve.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
Jul 23 12:39:46 nixos-thinkcentre-tiny systemd[1]: soft-serve.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit soft-serve.service has entered the 'failed' state with result 'exit-code'.
Jul 23 12:39:46 nixos-thinkcentre-tiny systemd[1]: Stopped Soft Serve git server.
░░ Subject: A stop job for unit soft-serve.service has finished
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A stop job for unit soft-serve.service has finished.
░░ 
░░ The job identifier is 206646 and the job result is done.
Jul 23 12:39:46 nixos-thinkcentre-tiny systemd[1]: soft-serve.service: Consumed 2.292s CPU time, received 1.4K IP traffic, sent 1.0K IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit soft-serve.service completed and consumed the indicated resources.
Jul 23 12:39:46 nixos-thinkcentre-tiny systemd[1]: Started Soft Serve git server.
░░ Subject: A start job for unit soft-serve.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit soft-serve.service has finished successfully.
░░ 
░░ The job identifier is 206646.
Jul 23 12:39:46 nixos-thinkcentre-tiny soft[2891029]: 2024-07-23 12:39:46 server: Starting HTTP server addr=:23433
Jul 23 12:39:46 nixos-thinkcentre-tiny soft[2891029]: 2024-07-23 12:39:46 server: Starting SSH server addr=:22
Jul 23 12:39:46 nixos-thinkcentre-tiny soft[2891029]: 2024-07-23 12:39:46 server: Starting Git daemon addr=:9418
Jul 23 12:39:46 nixos-thinkcentre-tiny soft[2891029]: 2024-07-23 12:39:46 server: Starting Stats server addr=:23233
```
### Additional context
I have openssh running on a different port, so 22 is definitely free. As it is a privileged port, I added the capability for binding to privileged ports to the service, but this still doesn't work (unexpected).
```
systemd.services.soft-serve.serviceConfig =
  let
       capNet = "CAP_NET_BIND_SERVICE";
  in {
    AmbientCapabilities = lib.mkForce capNet;
    CapabilityBoundingSet = lib.mkForce capNet;
  };
```
### Notify maintainers
@penguwin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329384
