From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak3_server: Refusing to build due to the service restarting too much
Date: Tue, 18 Feb 2025 23:17:49 +0000
Message-ID: <383194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383194
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When attempting to set up [Teamspeak3_server](https://search.nixos.org/packages?channel=24.11&show=teamspeak_server&from=0&size=50&sort=relevance&type=packages&query=teamspeak), I get an error when attempting to switching configurations where the service fails due to ```"Start request repeated too quickly"```. 

### Steps to reproduce

Add teamspeak3_server option in "services" on my nix config.
```nixos-rebuild --use-remote-sudo --impure switch```

### Expected behaviour

The package and its configuration to build successfully

### Screenshots

Results of ```systemctl status teamspeak3-server.service```

```
× teamspeak3-server.service - Teamspeak3 voice communication server daemon
     Loaded: loaded (/etc/systemd/system/teamspeak3-server.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Tue 2025-02-18 14:56:53 PST; 1min 31s ago
   Duration: 20ms
 Invocation: 863ce1a3274a43269b59258b8d95ee01
    Process: 1508 ExecStart=/nix/store/lb5cm1iqw744pwgbvfs3as62r9gia1k9-teamspeak-server-3.13.7/bin/ts3server dbsqlpath=/nix/store/lb5cm1iqw744pwgbvfs3as62r9gia1k9-teamspeak-server-3.13.7/lib/teamspeak/sql/ logpath=/var/log/teamspeak3-server/ license_accepted=1 default_voice_port=9>
   Main PID: 1508 (code=exited, status=1/FAILURE)

Feb 18 14:56:53 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 5.
Feb 18 14:56:53 HOSTNAME systemd[1]: teamspeak3-server.service: Start request repeated too quickly.
Feb 18 14:56:53 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
Feb 18 14:56:53 HOSTNAME systemd[1]: Failed to start Teamspeak3 voice communication server daemon.
...skipping...
```


### Relevant log output

```console
░░ Subject: A start job for unit teamspeak3-server.service has finished successfully
░░ A start job for unit teamspeak3-server.service has finished successfully.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Main process exited, code=exited, status=1/FAILURE
░░ An ExecStart= process belonging to unit teamspeak3-server.service has exited.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 1.
░░ Automatic restarting of the unit teamspeak3-server.service has been scheduled, as the result for
░░ Subject: A start job for unit teamspeak3-server.service has finished successfully
░░ A start job for unit teamspeak3-server.service has finished successfully.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Main process exited, code=exited, status=1/FAILURE
░░ An ExecStart= process belonging to unit teamspeak3-server.service has exited.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
Feb 18 15:10:29 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 2.
░░ Automatic restarting of the unit teamspeak3-server.service has been scheduled, as the result for
░░ Subject: A start job for unit teamspeak3-server.service has finished successfully
░░ A start job for unit teamspeak3-server.service has finished successfully.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Main process exited, code=exited, status=1/FAILURE
░░ An ExecStart= process belonging to unit teamspeak3-server.service has exited.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 3.
░░ Automatic restarting of the unit teamspeak3-server.service has been scheduled, as the result for
░░ Subject: A start job for unit teamspeak3-server.service has finished successfully
░░ A start job for unit teamspeak3-server.service has finished successfully.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Main process exited, code=exited, status=1/FAILURE
░░ An ExecStart= process belonging to unit teamspeak3-server.service has exited.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 4.
░░ Automatic restarting of the unit teamspeak3-server.service has been scheduled, as the result for
░░ Subject: A start job for unit teamspeak3-server.service has finished successfully
░░ A start job for unit teamspeak3-server.service has finished successfully.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Main process exited, code=exited, status=1/FAILURE
░░ An ExecStart= process belonging to unit teamspeak3-server.service has exited.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Scheduled restart job, restart counter is at 5.
░░ Automatic restarting of the unit teamspeak3-server.service has been scheduled, as the result for
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Start request repeated too quickly.
Feb 18 15:10:30 HOSTNAME systemd[1]: teamspeak3-server.service: Failed with result 'exit-code'.
░░ The unit teamspeak3-server.service has entered the 'failed' state with result 'exit-code'.
░░ Subject: A start job for unit teamspeak3-server.service has failed
░░ A start job for unit teamspeak3-server.service has finished with a failure.
```

### Additional context

When looking at the journalctl logs, there are multiple attempts at restarting the service. I decided to simply build the generation without switching, then reboot. I then get the same error in ```sudo systemctl status teamspeak3-server.service```, but nothing is shown in journalctl. Another thing to note, I looked at the source code for the package and I see nothing to make it restart all those times, so I suspect it might be something with how nix handles the package rather than an intentional thing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.77, NixOS, 24.11 (Vicuna), 24.11.20250217.c618e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mma8n3yfap91nw44hfcfyl18ffv5hl68-source`


### Notify maintainers

@Shados 
@Gerschtli 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383194
