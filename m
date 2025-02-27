From: "waspoza" <waspoza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?exim:_error_while_starting_the_service:_cannot_create_directory?= =?utf-8?q?_=E2=80=98/var/spool/exim=E2=80=99:_Permission_denied?=
Date: Thu, 27 Feb 2025 10:31:50 +0000
Message-ID: <385522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385522
X-GitHub-Login: waspoza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When systemd is starting exim i'm getting this error:
```
× exim.service - Exim Mail Daemon
     Loaded: loaded (/etc/systemd/system/exim.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2025-02-27 10:49:41 CET; 282ms ago
 Invocation: 521769a7c6c14a84ba571aad310799be
    Process: 8142 ExecStartPre=/nix/store/w1afiz8w4mdbnx9dpg8psc5jn0g9gavp-unit-script-exim-pre-start/bin/exim-pre-start (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 1.6M
        CPU: 10ms

Feb 27 10:49:41 bebian systemd[1]: Starting Exim Mail Daemon...
Feb 27 10:49:41 bebian exim-pre-start[8143]: /nix/store/6wgd8c9vq93mqxzc7jhkl86mv6qbc360-coreutils-9.5/bin/mkdir: cannot create directory ‘/var/spool/exim’: Permission denied
Feb 27 10:49:41 bebian systemd[1]: exim.service: Control process exited, code=exited, status=1/FAILURE
Feb 27 10:49:41 bebian systemd[1]: exim.service: Failed with result 'exit-code'.
Feb 27 10:49:41 bebian systemd[1]: Failed to start Exim Mail Daemon.

```

### Steps to reproduce

`services.exim.enable = true;`

### Expected behaviour

No errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I think this issue is caused by the preStart shell script:
```
systemd.services.exim = {
      description = "Exim Mail Daemon";
      wantedBy = [ "multi-user.target" ];
      restartTriggers = [ config.environment.etc."exim.conf".source ];
      serviceConfig = {
        ExecStart = "!${cfg.package}/bin/exim -bdf -q${cfg.queueRunnerInterval}";
        ExecReload = "!${coreutils}/bin/kill -HUP $MAINPID";
        User = cfg.user;
      };
      preStart = ''
        if ! test -d ${cfg.spoolDir}; then
          ${coreutils}/bin/mkdir -p ${cfg.spoolDir}
          ${coreutils}/bin/chown ${cfg.user}:${cfg.group} ${cfg.spoolDir}
        fi
      '';
    };
```
This script is being ran as user cfg.user which is exim by default, hence the privilege error. Also `chown` is redundant in this context.

### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.78, NixOS, 24.11 (Vicuna), 24.11.714734.8d81223bea41`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```



### Notify maintainers

@ajs124 
@4z3 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385522
