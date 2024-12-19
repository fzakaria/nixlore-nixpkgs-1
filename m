From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libsoup_2_4: Rename from libsoup
Date: Thu, 19 Dec 2024 23:40:20 +0000
Message-ID: <360908.c2555961773@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908#issuecomment-2555961773
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libsoup` -> `libsoup_2_4` rename breaks the `updateScript` which then breaks the `updateScript` fetcher for the `nixpkgs-update` bot.
```
$ nix-shell maintainers/scripts/update.nix --argstr path libsoup_2_4
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:261:3:
          260|   '';
          261|   shellHook = ''
             |   ^
          262|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Cannot find attribute ‘libsoup’.

```
> The 2.4 ABI branch has not been supported by upstream for a while now

Can we remove the `updateScript` from `libsoup_2_4`?
