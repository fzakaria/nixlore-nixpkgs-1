From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: split dev outputs from runtime
Date: Tue, 17 Jun 2025 15:50:08 +0000
Message-ID: <417077.rc2152615146@nixpkgs.nixlore.dev>
In-Reply-To: <417077.patch.867c79b3c9f7@nixpkgs.nixlore.dev>
References: <417077@nixpkgs.nixlore.dev> <417077.patch.867c79b3c9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417077#discussion_r2152615146
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
> @@ -23,12 +24,14 @@ mkMesonLibrary (finalAttrs: {
>  
>    workDir = ./.;
>  
> +  nativeBuildInputs = [ pkg-config ];
> +

This isn't needed, because it is always done in `mesonBuildLayer` in `nix/modular/packaging/components.nix`
