From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wlock: init
Date: Sun, 16 Mar 2025 00:53:05 +0000
Message-ID: <390070.c2727101111@nixpkgs.nixlore.dev>
In-Reply-To: <390070@nixpkgs.nixlore.dev>
References: <390070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390070#issuecomment-2727101111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well yes. You would need to enable the module instead of running the package directly.
> 
> Regular packages can't have suid binaries

Thanks for the reply.  This is the error I get after rebuilding:

```console
$ sudo nixos-rebuild switch --flake .
warning: Git tree '/path/to/flake' is dirty
building the system configuration...
warning: Git tree '/path/to/flake' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.serviceConfig':

       … while evaluating definitions from `/nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.script':

       … while evaluating definitions from `/nix/store/9q3dl2fz89pcw2n03x4wd44q04kc8yi8-source/nixos/modules/security/wrappers/default.nix':

       … while evaluating the option `security.wrappers.wlock.group':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `security.wrappers.wlock.group' was accessed but has no value defined. Try setting the option.
```
