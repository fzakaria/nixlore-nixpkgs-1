From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Fri, 23 May 2025 15:26:16 +0000
Message-ID: <407434.rc2104829164@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2104829164
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -871,6 +871,335 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +```nix
> +{ buildDenoPackage, pkgs }:
> +buildDenoPackage {
> +  pname = "myPackage";
> +  version = "0.1.0";
> +  denoDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
> +  src = pkgs.nix-gitignore.gitignoreSource [ ] ./.;

can't we let `callPackage` pass `nix-gitignore`?
