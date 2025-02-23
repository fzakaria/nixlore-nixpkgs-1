From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: hygenic splicing
Date: Sun, 23 Feb 2025 11:27:38 +0000
Message-ID: <384493.rc1966749393@nixpkgs.nixlore.dev>
In-Reply-To: <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
References: <384493@nixpkgs.nixlore.dev> <384493.patch.c489a3a09a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384493#discussion_r1966749393
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -75,6 +86,19 @@
> [...]
> +    selfHostHost = lib.makeScope pkgsHostHost.newScope f;
> +    selfHostTarget = lib.makeScope pkgsHostTarget.newScope f;
> +    selfTargetTarget = lib.optionalAttrs (pkgsTargetTarget ? newScope) (
> +      lib.makeScope pkgsTargetTarget.newScope f
> +    );
> +  };
> +  inherit f;
>  })

This avoids coupling with `pkgs.rustPlatform` that was introduced by `generateSplicesForMkScope "rustPlatform"`.
