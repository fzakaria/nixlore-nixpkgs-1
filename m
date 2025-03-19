From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/vdirsyncer: init
Date: Wed, 19 Mar 2025 09:40:23 +0000
Message-ID: <271024.c2735935912@nixpkgs.nixlore.dev>
In-Reply-To: <271024@nixpkgs.nixlore.dev>
References: <271024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271024#issuecomment-2735935912
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails. Seems like the password for the test user is not configured the right way.

```
machine # [   22.293690] radicale[854]: [854/Thread-15 (process_request_thread)] [INFO] PROPFIND request for '/' with depth '0' received from ::1 using 'vdirsyncer/0.19.3'
machine # [   22.294363] radicale[854]: 5:185m[854/Thread-15 (process_request_thread)] [WARNING] Failed login attempt from ::1: 'alice' (denyall)
machine # [   22.968108] radicale[854]: [854/Thread-15 (process_request_thread)] [INFO] PROPFIND response status for '/' with depth '0' in 0.674 seconds: 401 Unauthorized
machine # [   22.972630] radicale[854]: [854/Thread-16 (process_request_thread)] [INFO] PROPFIND request for '/.well-known/caldav' with depth '0' received from 127.0.0.1 using 'vdirsyncer/0.19.3'
machine # [   22.973339] radicale[854]: [854/Thread-16 (process_request_thread)] [INFO] PROPFIND response status for '/.well-known/caldav' with depth '0' in 0.002 seconds: 301 Moved Permanently
machine # [   22.975262] radicale[854]: [854/Thread-17 (process_request_thread)] [INFO] PROPFIND request for '/' with depth '0' received from ::1 using 'vdirsyncer/0.19.3'
machine # [   22.975881] radicale[854]: 5:185m[854/Thread-17 (process_request_thread)] [WARNING] Failed login attempt from ::1: 'alice' (denyall)
machine # [   23.587499] radicale[854]: [854/Thread-17 (process_request_thread)] [INFO] PROPFIND response status for '/' with depth '0' in 0.612 seconds: 401 Unauthorized
machine # [   23.594207] 9jfrfpc5rkbj9n5riy1xnj4v5mvzbbdg-vdirsyncer-discover-yes[1007]: error: Unknown error occurred: 401, message='Unauthorized', url='http://localhost:5232/'
machine # [   23.594772] 9jfrfpc5rkbj9n5riy1xnj4v5mvzbbdg-vdirsyncer-discover-yes[1007]: error: Use `-vdebug` to see the full traceback.
machine # [   23.631061] 9jfrfpc5rkbj9n5riy1xnj4v5mvzbbdg-vdirsyncer-discover-yes[1006]: yes: standard output: Broken pipe
machine # [   23.635063] systemd[1]: vdirsyncer@alice.service: Main process exited, code=exited, status=1/FAILURE
machine # [   23.635521] systemd[1]: 5:185mvdirsyncer@alice.service: Failed with result 'exit-code'.
machine # [   23.636351] systemd[1]: Failed to start synchronize calendars and contacts (alice).
machine # [   23.637534] systemd[1]: vdirsyncer@alice.service: Consumed 303ms CPU time, 35.6M memory peak, 14.2K incoming IP traffic, 15.9K outgoing IP traffic.
machine # Job for vdirsyncer@alice.service failed because the control process exited with error code.
machine # See "systemctl status vdirsyncer@alice.service" and "journalctl -xeu vdirsyncer@alice.service" for details.
machine: waiting for unit vdirsyncer@alice.service
machine: must fail: systemctl is-failed vdirsyncer@alice.service
Test "alice -> radicale" failed with error: "command `systemctl is-failed vdirsyncer@alice.service` unexpectedly succeeded"
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/wz0j2zi02rvnjiz37nn28h3gfdq61svz-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
```
