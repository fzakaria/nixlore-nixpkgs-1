From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrr: enable LTO by default
Date: Sat, 17 Aug 2024 23:09:48 +0000
Message-ID: <334578.rc1720848006@nixpkgs.nixlore.dev>
In-Reply-To: <334578.patch.cffc27daf06c@nixpkgs.nixlore.dev>
References: <334578@nixpkgs.nixlore.dev> <334578.patch.cffc27daf06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334578#discussion_r1720848006
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrr/package.nix b/pkgs/by-name/nr/nrr/package.nix
> @@ -5,12 +5,14 @@
> [...]
> +, lto ? true
>  , nrxAlias ? true
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "nrr";
>    version = "0.9.4";
> +  __structuredAttrs = true;

It is not obvious from the commit message why this is necessary.
