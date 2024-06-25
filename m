From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bsddb3-6.2.9
Date: Tue, 25 Jun 2024 14:10:23 +0000
Message-ID: <322424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322424
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
nixos-rebuild switch --upgrade

### Build log

```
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

       error: bsddb3-6.2.9 not supported for interpreter python3.11
```

### Notify maintainers

tbh I have no idea what's the issue here so not sure who to tag.
This might be a nixos simple mailserver issue as I have just found an open issue there that seems to be related. The issue was not there when I looked last week, so this issue ticket might be redundant if it is a nixos mailserver issue
https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/issues/293

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.11 (Vicuna), 24.11pre640871.c00d587b1a1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322424
