From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-web: Fix build failure
Date: Wed, 02 Oct 2024 13:04:54 +0000
Message-ID: <345812.rc1784492497@nixpkgs.nixlore.dev>
In-Reply-To: <345812.patch.6d1b22add055@nixpkgs.nixlore.dev>
References: <345812@nixpkgs.nixlore.dev> <345812.patch.6d1b22add055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345812#discussion_r1784492497
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-web/default.nix b/pkgs/development/tools/rust/cargo-web/default.nix
> @@ -13,16 +22,34 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-qualified-path.patch";
> +      url = "https://github.com/koute/cargo-web/commit/c9584542163d60d0aae6d6890509794e838e257f.patch";
> +      hash = "sha256-w59fXmrszptKt0llqGt0AF+0b3r9N6xUY6zQkpZnemE=";
> +    })

I'm not opposed to this fix but it make may sense to just disable warnings-as-error as clippy will keep getting more lints over time.
