From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix aarch64-linux builds
Date: Thu, 02 Nov 2023 23:05:49 +0000
Message-ID: <265108.rc1380872670@nixpkgs.nixlore.dev>
In-Reply-To: <265108.patch.ac16e103e170@nixpkgs.nixlore.dev>
References: <265108@nixpkgs.nixlore.dev> <265108.patch.ac16e103e170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265108#discussion_r1380872670
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -53,7 +53,13 @@ stdenv.mkDerivation rec {
> [...]
>      dontFixup = true;
>      outputHashMode = "recursive";
> -    outputHash = "sha256-KDJ8QmpwGb2lOdwWEl5y62pJiqEvpI59StfQZrN1PPE=";
> +    outputHash =
> +      let
> +        inherit (stdenv.hostPlatform) system;
> +      in
> +      if system == "aarch64-linux" then

Nit: Can't we just have `stdenv.hostPlatform.system` here? That let-in feels kind of unnecessary
