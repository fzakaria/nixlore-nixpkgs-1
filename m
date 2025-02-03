From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.qtmir: Increase Mir startup timeout to fix VM tests on weaker hardware
Date: Mon, 03 Feb 2025 18:58:32 +0000
Message-ID: <377247.c2631814090@nixpkgs.nixlore.dev>
In-Reply-To: <377247@nixpkgs.nixlore.dev>
References: <377247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377247#issuecomment-2631814090
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it seems like aarch64-linux OfBorg is just *way too weak* now to handle these tests: https://logs.ofborg.org/?attempt_id=3c0911a5-fc0a-467c-be1d-d012dcac5260&key=nixos%2Fnixpkgs.377247
```
machine # [  509.914776] systemd[1121]: Reached target Current graphical user session.
[...]
machine # [  611.723074] systemd[1121]: Starting Lomiri Shell...
[...]
machine # [  877.001391] lomiri[1231]: [2025-02-03:18:45:25.211] Empty ualAppId result for "openstore.openstore-team_openstore"
machine # [  877.018657] lomiri[1231]: [2025-02-03:18:45:25.248] Empty ualAppId result for "camera.ubports_camera"
machine # [  877.038945] lomiri[1231]: [2025-02-03:18:45:25.288] Empty ualAppId result for "gallery.ubports_gallery"
[...]
machine # [  911.731727] systemd[1121]: lomiri.service: start operation timed out. Terminating.
machine # [  911.974830] lomiri[1231]: [2025-02-03 18:45:59.939705] < - debug - > mirserver: Handling Terminated from pid=1121
machine # [  912.023246] lomiri[1231]: [2025-02-03:18:45:59.941] Signal caught by Mir, stopping Mir server..
[...]
machine # [ 1001.914594] systemd[1121]: lomiri.service: State 'stop-sigterm' timed out. Killing.
machine # [ 1001.938880] systemd[1121]: lomiri.service: Killing process 1231 (.lomiri-wrapped) with signal SIGKILL.
machine # [ 1001.957827] systemd[1121]: lomiri.service: Killing process 1305 (.lomiri-wra-ust) with signal SIGKILL.
machine # [ 1001.967797] systemd[1121]: lomiri.service: Killing process 1308 (n/a) with signal SIGKILL.
machine # [ 1001.982550] systemd[1121]: lomiri.service: Killing process 1311 (n/a) with signal SIGKILL.
machine # [ 1001.994977] systemd[1121]: lomiri.service: Killing process 1319 (n/a) with signal SIGKILL.
machine # [ 1002.004176] systemd[1121]: lomiri.service: Killing process 1320 (n/a) with signal SIGKILL.
machine # [ 1002.017849] systemd[1121]: lomiri.service: Killing process 1321 (n/a) with signal SIGKILL.
machine # [ 1002.026810] systemd[1121]: lomiri.service: Killing process 1322 (n/a) with signal SIGKILL.
machine # [ 1002.035474] systemd[1121]: lomiri.service: Killing process 1323 (n/a) with signal SIGKILL.
machine # [ 1002.043528] systemd[1121]: lomiri.service: Killing process 1324 (n/a) with signal SIGKILL.
machine # [ 1002.051703] systemd[1121]: lomiri.service: Killing process 1326 (n/a) with signal SIGKILL.
machine # [ 1002.059548] systemd[1121]: lomiri.service: Killing process 1383 (Thread (pooled)) with signal SIGKILL.
machine # [ 1004.794760] systemd[1121]: lomiri.service: Main process exited, code=killed, status=9/KILL
machine # [ 1006.795914] systemctl[1412]: Failed to start lal-application-end.target: Unit lal-application-end.target not found.
machine # [ 1006.946480] systemd[1121]: lomiri.service: Failed with result 'timeout'.
machine # [ 1006.993915] systemd[1121]: Failed to start Lomiri Shell.
machine # [ 1007.026991] systemd[1121]: lomiri.service: Consumed 2min 25.735s CPU time, 231.6M memory peak.
machine # [ 1007.075681] systemd[1121]: Reached target Current graphical user session.
machine # [ 1007.123208] systemctl[1229]: Job for lomiri.service failed because a timeout was exceeded.
machine # [ 1007.141278] systemctl[1229]: See "systemctl --user status lomiri.service" and "journalctl --user -xeu lomiri.service" for details.
```
Maybe I'll try to get my raspi up again to handle aarch64 testing for my own needs. Sigh.

I suppose this PR is done from my side then.

Edit: Grr, resolving leftover issues from trying to get OfBorg working…

Edit 2: And getting eval comparison results workflow working, so I can `nixpkgs-review` without evaling Nixpkgs…
