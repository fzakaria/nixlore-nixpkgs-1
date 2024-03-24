From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Sun, 24 Mar 2024 15:14:57 +0000
Message-ID: <297238.rc1536840724@nixpkgs.nixlore.dev>
In-Reply-To: <297238.rc1536657349@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev> <297238.rc1536657349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#discussion_r1536840724
X-GitHub-Login: quantenzitrone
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

I used patches at first, but since we have to vendor the Cargo.toml anyway due to git dependencies, I thought this to be the simpler solution.
