From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gonic.enable Fails nixos-rebuild
Date: Mon, 20 May 2024 22:14:35 +0000
Message-ID: <313254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313254
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting in /etc/nixos/configuration.nix on nixos-unstable:
services.gonic.enable = true;

Fails a sudo nixos-rebuild switch with the following message:
$ sudo nixos-rebuild switch 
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

       error: attribute 'music-path' missing

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/audio/gonic.nix:67:14:

           66|           cfg.settings.podcast-path
           67|         ] ++ cfg.settings.music-path
             |              ^
           68|         ++ lib.optional (cfg.settings.tls-cert != null) cfg.settings.tls-cert


### Steps To Reproduce
Steps to reproduce the behavior:
1. In /etc/nixos/configuration.nix set: services.gonic.enable = true;
2. sudo nixos-rebuild switch
3. Error presents itself

### Expected behavior
Expecting sudo nixos-rebuild switch to complete successfully.

### Screenshots

### Additional context

### Notify maintainers

@autrimpo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05pre628669.6c0b7a92c301`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313254
