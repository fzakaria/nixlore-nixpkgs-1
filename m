From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: recreate under by-name
Date: Sun, 07 Jul 2024 11:51:49 +0000
Message-ID: <324199.c2212422318@nixpkgs.nixlore.dev>
In-Reply-To: <324199@nixpkgs.nixlore.dev>
References: <324199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324199#issuecomment-2212422318
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this broke eval:

```
error:
       … while calling the 'head' builtin

         at /nix/store/pps0ryglnbx1p277ghzv4ax1is1lsb3c-nixpkgs-src/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/pps0ryglnbx1p277ghzv4ax1is1lsb3c-nixpkgs-src/lib/modules.nix:821:9:

          820|     in warnDeprecation opt //
          821|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          822|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'nv-codec-headers-12' missing

       at /nix/store/pps0ryglnbx1p277ghzv4ax1is1lsb3c-nixpkgs-src/pkgs/by-name/nv/nv-codec-headers/package.nix:16:12:

           15|     "11" = sources.nv-codec-headers-11;
           16|     "12" = sources.nv-codec-headers-12;
             |            ^
           17|   }.${majorVersion};
```
