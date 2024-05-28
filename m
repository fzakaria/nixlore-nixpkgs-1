From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teleport unable to find getent binary
Date: Tue, 28 May 2024 15:57:12 +0000
Message-ID: <315389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315389
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running the Teleport service, while it is functional, it logs errors complaining that it can't find the `getent` binary:

```
May 28 17:47:10 home systemd[1]: Started teleport.service.
May 28 17:47:12 home teleport[3086968]: ERRO             "Error during temporary user cleanup: cant find getent binary\n\texec: \"getent\": executable file not found in $PATH" srv/usermgmt.go:469
```

Might just need some careful application of `patchelf`?

### Steps To Reproduce

Steps to reproduce the behavior:

1. Set `services.teleport.enable = true;`.
2. Connect to a host using `tsh ssh …`.
3. `systemctl status teleport` and check for the error logs.

### Expected behavior

There should be no errors logged to the journal.

### Notify maintainers

@freezeboy, @arianvp, @justinas, @sigma, @tomberek, @techknowlogick (sorry for the mass mention).


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
L1 ao@home ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1-lixpre20240506-b6799ab`
 - channels(root): `""`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315389
