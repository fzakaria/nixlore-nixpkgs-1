From: "wladmis" <wladmis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aa-logprof crashed
Date: Sat, 14 Oct 2023 13:49:44 +0000
Message-ID: <261059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261059
X-GitHub-Login: wladmis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
aa-logprof crashed with the following python traceback:
```console
Traceback (most recent call last):
  File "/nix/store/wwflplyq7blip223cydg01zhs4qyjngp-apparmor-utils-3.1.6/bin/.aa-logprof-wrapped", line 17, in <module>
    import apparmor.aa as apparmor
ModuleNotFoundError: No module named 'apparmor'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Nix 23.05 installed.
2. security.apparmor.enabled = true is set, apparmor-utils is in environment.systemPackages.
3. Run aa-logprof as a superuser.

### Expected behavior
aa-logprof produces reports of AppArmor profiles incidents.

### Notify maintainers

@julm @thoughtpolice @ajs124

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.3242.da5adce0ffaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261059
