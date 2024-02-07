From: "rayanamal" <rayanamal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell regression: shells other than bash do not get the correct $PATH when --pure flag is used
Date: Wed, 07 Feb 2024 11:56:19 +0000
Message-ID: <286976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286976
X-GitHub-Login: rayanamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In nix-shell scripts, shells except bash do not inherit the correct $PATH when --pure flag is used. This was not the case in the past, at least - as far as I can remember - on NixOS 23.05.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Extract and execute the files I uploaded [archive.zip](https://github.com/NixOS/nixpkgs/files/14193342/archive.zip)
. Only `with-bash.sh` works. Others
   - Fail to print the same $PATH as bash, and
   - Do not recognize the packages `git` and `make` which were given to the nix-shell script, as a consequence of the former point.  

### Expected behavior
No errors printed, all scripts successfully execute the commands `git` and `make`. 
Specifically in this script, the repository is cloned and built, the binaries `dtlp` and `etlp` are produced in the directory `timelock`. 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.3805.53fbe41cf76b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286976
