From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: fix some eval errors and warnings
Date: Sat, 26 Apr 2025 16:46:55 +0000
Message-ID: <401553.rc2061485870@nixpkgs.nixlore.dev>
In-Reply-To: <401553.rc2061412322@nixpkgs.nixlore.dev>
References: <401553@nixpkgs.nixlore.dev> <401553.rc2061412322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401553#discussion_r2061485870
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vm-variant.nix b/nixos/tests/vm-variant.nix
> @@ -6,12 +6,13 @@ let
>    evalConfig = import ../lib/eval-config.nix;
>  
>    nixos = evalConfig {
> +    system = pkgs.stdenv.hostPlatform.system;

If I don't set, it fails with:

```
error:
       … while evaluating a branch condition
         at /nix/store/rr7yw78dk175v8kbn08h9rr48nfhr1nm-source/nixos/tests/all-tests.nix:23:5:
           22|     val:
           23|     if isAttrs val then
             |     ^
           24|       if hasAttr "test" val then

       … while calling the 'isAttrs' builtin
         at /nix/store/rr7yw78dk175v8kbn08h9rr48nfhr1nm-source/nixos/tests/all-tests.nix:23:8:
           22|     val:
           23|     if isAttrs val then
             |        ^
           24|       if hasAttr "test" val then

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'currentSystem' missing
       at /nix/store/rr7yw78dk175v8kbn08h9rr48nfhr1nm-source/nixos/lib/eval-config.nix:15:12:
           14|   #     of a breaking change. To set it modularly, pass `null`.
           15|   system ? builtins.currentSystem,
             |            ^
           16|   # !!! is this argument needed any more? The pkgs argument can

```
