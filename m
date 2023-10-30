From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Errormessage in CI is not very helpful when trying to use an alias
Date: Mon, 30 Oct 2023 21:11:31 +0000
Message-ID: <264453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264453
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I ran into an error when creating this PR https://github.com/NixOS/nixpkgs/pull/264389 because I was using `alsaLib` instead of `alsa-lib`.

The error message shown is not very helpful and didn't allow me to solve the problem.
This is the build log: https://gist.github.com/GrahamcOfBorg/0b3f5d6c8d88a9e65bbdb06597c8e808

Thankfully @infinisil  over on matrix was able to help and also asked me to open an issue to improve the error message.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build https://github.com/NixOS/nixpkgs/pull/264389 but with `alsaLib` instead of `alsa-lib`

### Expected behavior
A error message telling me what I did wrong is shown

### Notify maintainers

@infinisil

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264453
