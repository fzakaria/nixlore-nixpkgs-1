From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpad: gcc-14 fix
Date: Wed, 01 Jan 2025 12:19:47 +0000
Message-ID: <369787.rc1900386773@nixpkgs.nixlore.dev>
In-Reply-To: <369787.patch.ce7b7b0c6389@nixpkgs.nixlore.dev>
References: <369787@nixpkgs.nixlore.dev> <369787.patch.ce7b7b0c6389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369787#discussion_r1900386773
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpad/package.nix b/pkgs/by-name/br/breakpad/package.nix
> @@ -22,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-8AkC/8oX4OWAcV21laJ0AeMRB9G04rFc6UJFy7Wus4A=";
>    };
>  
> +  patches = lib.optional (finalAttrs.version == "2023.06.01") (fetchpatch {

This affects older breakpad versions as well. The stdenv bump specifically broke it.
