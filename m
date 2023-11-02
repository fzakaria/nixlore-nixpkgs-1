From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix aarch64-linux builds
Date: Thu, 02 Nov 2023 23:08:01 +0000
Message-ID: <265108.rc1380873611@nixpkgs.nixlore.dev>
In-Reply-To: <265108.rc1380872670@nixpkgs.nixlore.dev>
References: <265108@nixpkgs.nixlore.dev> <265108.rc1380872670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265108#discussion_r1380873611
X-GitHub-Login: getchoo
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

i used the let in so that it would be easier to add more systems in the future like `i686-linux` or darwin; it's pointless now, but hopefully it'll help later
