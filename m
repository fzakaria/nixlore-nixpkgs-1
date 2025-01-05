From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Sun, 05 Jan 2025 22:34:24 +0000
Message-ID: <366755.rc1903352354@nixpkgs.nixlore.dev>
In-Reply-To: <366755.patch.28988d08f431@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev> <366755.patch.28988d08f431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#discussion_r1903352354
X-GitHub-Login: jbedo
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

I'm confused why this needs to be native, I think this is linked against rather than used at build time. I see it's still part of `buildInputs`, but which one will get linked against?
