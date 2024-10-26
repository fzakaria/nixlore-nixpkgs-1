From: "ThePurox" <ThePurox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_tandoor-recipes_due_to_CVE-2024-28397_in_python3?= =?utf-8?q?.11-js2py-0.74=E2=80=99?=
Date: Sat, 26 Oct 2024 13:01:24 +0000
Message-ID: <351433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351433
X-GitHub-Login: ThePurox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add `services.tandoor-recipes.enable=true;` to `configuration.nix`
2. run `nixos-rebuild`

### Build log

```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.11-js2py-0.74’ in /nix/store/wcfpskhg6pnwhxdyjaranxmz2h7310j8-nixos-24.05/nixos/pkgs/development/python-modules/js2py/default.nix:41 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2024-28397
```


### Notify maintainers

@SuperSandro2000 @dotlambda 

### Metadata
---
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 24.05 (Uakari), 24.05.5744.dc2e0028d274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351433
