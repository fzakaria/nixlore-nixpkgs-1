From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Sat, 23 Mar 2024 16:25:03 +0000
Message-ID: <297238.rc1536657349@nixpkgs.nixlore.dev>
In-Reply-To: <297238.patch.fedd84da415f@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev> <297238.patch.fedd84da415f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#discussion_r1536657349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2luks/package.nix b/pkgs/by-name/fi/fido2luks/package.nix
> @@ -16,17 +16,32 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-bXwaFiRHURvS5KtTqIj+3GlGNbEulDgMDP51ZiO1w9o=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
> +  postPatch = ''
> +    rm Cargo.toml Cargo.lock
> +    ln -s ${./Cargo.toml} Cargo.toml
> +    ln -s ${./Cargo.lock} Cargo.lock

Whats the reason why we delete both files? Can't we work with patches?
