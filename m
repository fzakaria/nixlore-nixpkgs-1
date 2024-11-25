From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:45:25 +0000
Message-ID: <357053.rc1857180190@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.0fb0aa526a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857180190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -46,7 +46,6 @@
>  let
>    # Create a patch against src based on changes applied in patchCommands
>    mkPatch = { name, src, patchCommands }: runCommand "${name}-k2pdfopt.patch" { inherit src; } ''
> -    source $stdenv/setup
>      unpackPhase

I don't really understand what is supposed to go on here:
- runCommand passes the string as `buildCommand` to the derivation.
- `buildCommand` is evaled **in** `stdenv/setup.sh`.
- so there should be no reason to source stdenv/setup *again*?
