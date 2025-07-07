From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: 0.6.14 -> 0.6.17
Date: Mon, 07 Jul 2025 07:26:59 +0000
Message-ID: <423128.rc2189205602@nixpkgs.nixlore.dev>
In-Reply-To: <423128.patch.007039e8a2ee@nixpkgs.nixlore.dev>
References: <423128@nixpkgs.nixlore.dev> <423128.patch.007039e8a2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423128#discussion_r2189205602
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
> @@ -54,16 +41,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    sha256 = "sha256-iJrnNDSMich5OzEbPgnQWLVz6Zj/MUIzEsaBzqVdoDg=";
> +    sha256 = "sha256-0Dgcl1r+j86WVhkyJNJxUnk85vrtD1fBBxfJkV0mcAI=";
>    };
>  
>    # Upstream doesn't include the lockfile so we need to add it back
> -  postUnpack = ''
> -    cp ${cargoLock} ${finalAttrs.src.name}/Cargo.lock
> +  postPatch = ''

Note: I changed this to `postPatch` because it seems to be the overwhelmingly common way to handle adding `Cargo.lock` in situations like this.
