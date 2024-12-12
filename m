From: "echometerain" <echometerain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: fix alias neovim is still in node-packages.nix
Date: Thu, 12 Dec 2024 00:55:27 +0000
Message-ID: <357119.c2537511247@nixpkgs.nixlore.dev>
In-Reply-To: <357119@nixpkgs.nixlore.dev>
References: <357119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357119#issuecomment-2537511247
X-GitHub-Login: echometerain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still encountering this issue on 24.11:
```
error:
       … while calling the 'head' builtin
         at /nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Alias neovim is still in node-packages.nix
```
