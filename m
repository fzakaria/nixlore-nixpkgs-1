From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sun, 16 Mar 2025 22:52:03 +0000
Message-ID: <390070.c2727694922@nixpkgs.nixlore.dev>
In-Reply-To: <390070@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#issuecomment-2727694922
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't build on my system.

```console
error:
       … while calling the 'head' builtin
         at /nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.serviceConfig':

       … while evaluating definitions from `/nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.script':

       … while evaluating definitions from `/nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/nixos/modules/security/wrappers/default.nix':

       … while evaluating the option `security.wrappers.wlock.source':

       … while evaluating definitions from `/nix/store/6mji4xwck5qhd86q1dl9c4yw4l3safa5-source/nixos/modules/services/desktops/wlock.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: An option declaration for `services.wlock.package' has type
       `lambda' rather than an attribute set.
       Did you mean to define this outside of `options'?
```
