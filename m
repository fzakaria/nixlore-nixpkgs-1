From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Mon, 11 Nov 2024 20:23:03 +0000
Message-ID: <354367.c2468962031@nixpkgs.nixlore.dev>
In-Reply-To: <354367@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#issuecomment-2468962031
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change unfortunately breaks `nix-prefetch ninja`, and as a consequence also `nix-prefetch invidious` and probably lots of other packages. I don't know why. See https://github.com/NixOS/nixpkgs/pull/355086#issuecomment-2468959055

```console
$ nix-prefetch -I nixpkgs=. ninja
error:
       … while evaluating attribute 'log'

       … while calling the 'head' builtin
         at /home/n/git/nixpkgs/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'name'
         at /home/n/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7:
          335|     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          336|       name =
             |       ^
          337|         let

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'rev' missing
       at /home/n/git/nixpkgs/pkgs/by-name/ni/ninja/package.nix:19:34:
           18|   pname = "ninja";
           19|   version = lib.removePrefix "v" finalAttrs.src.rev;
             |                                  ^
           20|
```
