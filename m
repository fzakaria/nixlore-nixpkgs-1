From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Mon, 27 Jan 2025 12:28:57 +0000
Message-ID: <376115.c2615631020@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#issuecomment-2615631020
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/search?q=lang%3Anix+linuxpackages.zfs&type=code
> 
> Doesn't appear to be publicly used. Everything there is either old nixpkgs, or one 9-year old use in a cron job.

this actually broke my code, (yes there will always be that person, yes ill cope with it, still for the record)

https://hydra.kyouma.net/jobset/zuzeos/zuzeos-main#tabs-errors

```
in job ‘nixosConfigurations.spacecore’:
error:
       … while calling the 'head' builtin
         at /nix/store/vg3rs6imxilxn66gf6vb8m98d7ib35f8-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/vg3rs6imxilxn66gf6vb8m98d7ib35f8-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: linuxPackages.zfs has been removed, use zfs_* instead, or linuxPackages.${pkgs.zfs.kernelModuleAttribute}
```
