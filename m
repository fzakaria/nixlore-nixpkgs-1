From: "behrica" <behrica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: leiningen always uses java from package 'jdk"
Date: Tue, 23 Apr 2024 11:49:00 +0000
Message-ID: <306267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306267
X-GitHub-Login: behrica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to use `leiningen` and decide the jdk version its using
### Steps To Reproduce
Steps to reproduce the behavior:
1. install package leiningen
2.  install alternative jdk, for example: jdk21
3.  force JAVA used by leiningen version via:  JAVA_HOME=/nix/store/iqz8lfhx69qxb0ydixfldsf0wiw87q34-openjdk-21+35 lein version

### Expected behavior
java 21 should get reported and used
Leiningen 2.10.0 on Java 21 

### found behaviour
`default`  jdk is used:
Leiningen 2.10.0 on Java 19.0.2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.5987.d272ca50d1f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, unstable"`
 - channels(carsten): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306267
