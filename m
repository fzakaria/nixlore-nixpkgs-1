From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: domainname.service failing to start at boot
Date: Sat, 18 Jan 2025 10:22:55 +0000
Message-ID: <374770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374770
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`sudo /nix/store/7zbg91n5qxdh755g838mblynfikvh725-net-tools-2.10/bin/domainname [domain name omitted]`

### Steps to reproduce

1. Set `networking.domain`
2. Apply
3. Reboot

### Expected behaviour

All services should start successfully

### Screenshots

_No response_

### Relevant log output

```console
-- Boot 1e5176912dc44e6f8e12183874c44948 --
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
Jan 18 10:23:47 sus systemd[1]: domainname.service: Deactivated successfully.
Jan 18 10:23:47 sus systemd[1]: Finished domainname.service.
Jan 18 10:23:47 sus systemd[1]: Starting domainname.service...
Jan 18 10:23:48 sus systemd[1]: domainname.service: Deactivated successfully.
Jan 18 10:23:48 sus systemd[1]: Finished domainname.service.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Start request repeated too quickly.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Failed with result 'start-limit-hit'.
Jan 18 10:23:48 sus systemd[1]: Failed to start domainname.service.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Start request repeated too quickly.
Jan 18 10:23:48 sus systemd[1]: domainname.service: Failed with result 'start-limit-hit'.
Jan 18 10:23:48 sus systemd[1]: Failed to start domainname.service.
```

### Additional context

Using nixpkgs 5df43628fdf08d642be8ba5b3625a6c70731c19c.

Service description:

```
❯ systemctl status --lines=0 domainname.service 
× domainname.service
     Loaded: loaded (/etc/systemd/system/domainname.service; enabled; preset: ignored)
     Active: failed (Result: start-limit-hit) since Sat 2025-01-18 10:23:48 CET; 58min ago
 Invocation: c0cd4cb515df4ee58f208546a6442ecc
    Process: 1274 ExecStart=/nix/store/7zbg91n5qxdh755g838mblynfikvh725-net-tools-2.10/bin/domainname [omitted] (code=exited, status=0/SUCCESS)
   Main PID: 1274 (code=exited, status=0/SUCCESS)
```

I'm confused why it says "Active: failed", but the process exit status says "status=0/SUCCESS". running the `ExecStart` command above (with the actual domain name) as root succeeds.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/374770
