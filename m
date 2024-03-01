From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oci-containers: one-shot Docker container's service not stopping gracefully
Date: Fri, 01 Mar 2024 11:24:54 +0000
Message-ID: <292551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292551
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a **Docker** (not Podman) container that is "one-shot" (that is, it eventually stops a few minutes after starting) and is on a systemd timer.
However, since #248315 was merged, it now errors out when stopping due to `docker stop [container name]` failing (container does not exist anymore).

### Steps To Reproduce

This is my configuration: https://github.com/diogotcorreia/dotfiles/blob/2519f0c4eade7ed90b3ba281ec52c622ff173a9f/hosts/hera/firefly-iii.nix#L33-L75

Start the service with `sudo systemctl start docker-firefly-auto-importer.service`

### Expected behavior
The service should exit successfully upon container exit.

### Screenshots
```
❯ sudo systemctl status docker-firefly-auto-importer.service
× docker-firefly-auto-importer.service
     Loaded: loaded (/etc/systemd/system/docker-firefly-auto-importer.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Fri 2024-03-01 10:45:40 WET; 24min ago
   Duration: 1min 13.072s
TriggeredBy: ● docker-firefly-auto-importer.timer
    Process: 3192910 ExecStartPre=/nix/store/mh0017qbf0ry3p1m8nz6qy3by9j396hp-unit-script-docker-firefly-auto-importer-pre-start/bin/docker-firefl>
    Process: 3192915 ExecStartPre=/nix/store/v8kb0hsp33nk35nyfki2rpi3cb38mx7b-pre-start/bin/pre-start (code=exited, status=0/SUCCESS)
    Process: 3192925 ExecStart=/nix/store/j7bfxfglabrv17avpy5h7qzr6dwcgywm-unit-script-docker-firefly-auto-importer-start/bin/docker-firefly-auto->
    Process: 3193906 ExecStop=/nix/store/41fcj7lmyi518w7wn4i6fmj6hqmza8gc-unit-script-docker-firefly-auto-importer-pre-stop/bin/docker-firefly-aut>
    Process: 3193914 ExecStopPost=/nix/store/wg33wv5ysl5l0wfd34nizaq9ir3zf2ac-unit-script-docker-firefly-auto-importer-post-stop/bin/docker-firefl>
   Main PID: 3192925 (code=exited, status=0/SUCCESS)
         IP: 10.9K in, 3.5K out
         IO: 3.5M read, 0B written
        CPU: 443ms

Mar 01 10:45:38 hera docker-firefly-auto-importer-start[3192925]: [2024-03-01 10:45:38] production.DEBUG: Messages count: 0
Mar 01 10:45:38 hera docker-firefly-auto-importer-start[3192925]: [2024-03-01 10:45:38] production.DEBUG: Warnings count: 0
Mar 01 10:45:38 hera docker-firefly-auto-importer-start[3192925]: [2024-03-01 10:45:38] production.DEBUG: Errors count  : 2
Mar 01 10:45:38 hera docker-firefly-auto-importer-start[3192925]: [2024-03-01 10:45:38] production.DEBUG: If no error below this line, mail was se>
Mar 01 10:45:38 hera docker-firefly-auto-importer-start[3192925]: [2024-03-01 10:45:38] production.DEBUG: If no error above this line, mail was se>
Mar 01 10:45:40 hera docker-firefly-auto-importer-pre-stop[3193907]: Error response from daemon: No such container: firefly-auto-importer
Mar 01 10:45:40 hera systemd[1]: docker-firefly-auto-importer.service: Control process exited, code=exited, status=1/FAILURE
Mar 01 10:45:40 hera docker-firefly-auto-importer-post-stop[3193915]: Error response from daemon: No such container: firefly-auto-importer
Mar 01 10:45:40 hera systemd[1]: docker-firefly-auto-importer.service: Failed with result 'exit-code'.
Mar 01 10:45:40 hera systemd[1]: docker-firefly-auto-importer.service: Consumed 443ms CPU time, read 3.5M from disk, written 0B to disk, received >
```
### Additional context

This does work if I override the service's pre-stop script with `preStop = lib.mkForce "${config.virtualisation.oci-containers.backend} stop firefly-auto-importer || true";`.

Expected service status with the fix
```
❯ sudo systemctl status docker-firefly-auto-importer.service
○ docker-firefly-auto-importer.service
     Loaded: loaded (/etc/systemd/system/docker-firefly-auto-importer.service; linked; preset: enabled)
     Active: inactive (dead) since Fri 2024-03-01 11:20:14 WET; 2min 5s ago
   Duration: 1min 15.596s
TriggeredBy: ● docker-firefly-auto-importer.timer
    Process: 3215140 ExecStartPre=/nix/store/mh0017qbf0ry3p1m8nz6qy3by9j396hp-unit-script-docker-firefly-auto-importer-pre-start/bin/docker-firefl>
    Process: 3215145 ExecStartPre=/nix/store/v8kb0hsp33nk35nyfki2rpi3cb38mx7b-pre-start/bin/pre-start (code=exited, status=0/SUCCESS)
    Process: 3215153 ExecStart=/nix/store/j7bfxfglabrv17avpy5h7qzr6dwcgywm-unit-script-docker-firefly-auto-importer-start/bin/docker-firefly-auto->
    Process: 3215996 ExecStop=/nix/store/jwwp8jg70qd4l33gz8yznjcn2jpsrj15-unit-script-docker-firefly-auto-importer-pre-stop/bin/docker-firefly-aut>
    Process: 3216005 ExecStopPost=/nix/store/wg33wv5ysl5l0wfd34nizaq9ir3zf2ac-unit-script-docker-firefly-auto-importer-post-stop/bin/docker-firefl>
   Main PID: 3215153 (code=exited, status=0/SUCCESS)
         IP: 10.9K in, 3.5K out
        CPU: 423ms

Mar 01 11:20:10 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:10] production.INFO: Will send report message.
Mar 01 11:20:10 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:10] production.DEBUG: Messages count: 0
Mar 01 11:20:10 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:10] production.DEBUG: Warnings count: 0
Mar 01 11:20:10 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:10] production.DEBUG: Errors count  : 2
Mar 01 11:20:10 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:10] production.DEBUG: If no error below this line, mail was se>
Mar 01 11:20:11 hera docker-firefly-auto-importer-start[3215153]: [2024-03-01 11:20:11] production.DEBUG: If no error above this line, mail was se>
Mar 01 11:20:14 hera docker-firefly-auto-importer-pre-stop[3215997]: Error response from daemon: No such container: firefly-auto-importer
Mar 01 11:20:14 hera docker-firefly-auto-importer-post-stop[3216006]: Error response from daemon: No such container: firefly-auto-importer
Mar 01 11:20:14 hera systemd[1]: docker-firefly-auto-importer.service: Deactivated successfully.
Mar 01 11:20:14 hera systemd[1]: docker-firefly-auto-importer.service: Consumed 423ms CPU time, received 10.8K IP traffic, sent 3.5K IP traffic.
```
### Notify maintainers

@apeschar Since you were the last one to change the pre-stop script.

I'll be submitting a PR shortly.

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.17, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292551
