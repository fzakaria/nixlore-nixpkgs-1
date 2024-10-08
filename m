From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tabby: 0.11.0 -> 0.14.0
Date: Tue, 08 Oct 2024 18:39:13 +0000
Message-ID: <334179.rc1792344694@nixpkgs.nixlore.dev>
In-Reply-To: <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
References: <334179@nixpkgs.nixlore.dev> <334179.patch.c6fda478ae7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334179#discussion_r1792344694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -66,70 +71,71 @@ let
> [...]
> +    hash = "sha256-NA+Shkn+m5yZh9kOkvt+280JvFykReMrz7R0OP5x3AA=";
> +    fetchSubmodules = false;
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = fetchurl {
> +      url = "https://raw.githubusercontent.com/TabbyML/tabby/v${version}/Cargo.lock";

That is causing IFD. You must copy the file to the repo where it was previously and change this line back.
