From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Mon, 06 Jan 2025 08:34:56 +0000
Message-ID: <366755.rc1903834527@nixpkgs.nixlore.dev>
In-Reply-To: <366755.rc1903352354@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev> <366755.rc1903352354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#discussion_r1903834527
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -28,12 +28,21 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    dontUseImakeConfigure = true;
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    bison
> +    curl

Found the other references. Fixed path of curl-config now.
