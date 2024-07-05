From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: override libcef with obs build
Date: Fri, 05 Jul 2024 10:02:33 +0000
Message-ID: <317589.rc1666613006@nixpkgs.nixlore.dev>
In-Reply-To: <317589.patch.d8d97d0dee77@nixpkgs.nixlore.dev>
References: <317589@nixpkgs.nixlore.dev> <317589.patch.d8d97d0dee77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317589#discussion_r1666613006
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -198,9 +214,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      eclairevoyant
> +      jb55
> +      materus
> +      fpletz
> +    ];
>      license = with licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
> -    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
> +    platforms = [

The architecture should be changed to only list `x86_64-linux` because the binary build of CEF provided by upstream is x86_64 only.
