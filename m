From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Sat, 30 Mar 2024 18:18:25 +0000
Message-ID: <299579.rc1545473068@nixpkgs.nixlore.dev>
In-Reply-To: <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1545473068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    owner = "GNOME/Incubator";
> +    repo = "papers";
> +    rev = "4374535f4f5e5cea613b2df7b3dc99e97da27d99";
> +    hash = "sha256-wjLRGENJ+TjXV3JPn/lcqv3DonAsJrC0OiLs1DoNHkc=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/shell-rs/Cargo.lock";

You cannot import stuff from a derivation, IFD is not allowed in Nixpkgs.
