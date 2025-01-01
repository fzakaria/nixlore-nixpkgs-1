From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: fix various modules after `with lib` removal
Date: Wed, 01 Jan 2025 22:29:18 +0000
Message-ID: <370042.c2567166220@nixpkgs.nixlore.dev>
In-Reply-To: <370042@nixpkgs.nixlore.dev>
References: <370042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370042#issuecomment-2567166220
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixos-rebuild build --flake ./
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.tor.serviceConfig':

       … while evaluating definitions from `/nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/nixos/modules/services/security/tor.nix':

       … while evaluating the option `services.tor.settings.ControlPort."[definition 1-entry 1]".flags':

       … while evaluating definitions from `<unknown-file>':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'filter'
       at /nix/store/l37arkx5fminj1wk5yzajp283q9jrdiz-source/nixos/modules/services/security/tor.nix:931:33:
          930|                       config = {
          931|                         flags = filter (name: config.${name} == true) flags;
             |                                 ^
          932|                       };
```
