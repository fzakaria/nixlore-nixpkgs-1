From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: added darwin support; fix version
Date: Tue, 27 May 2025 11:39:33 +0000
Message-ID: <409672.rc2108960339@nixpkgs.nixlore.dev>
In-Reply-To: <409672.rc2108111290@nixpkgs.nixlore.dev>
References: <409672@nixpkgs.nixlore.dev> <409672.rc2108111290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409672#discussion_r2108960339
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -90,11 +104,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  postFixup = ''
> -    wrapProgram $out/bin/yaak-app \
> -      --inherit-argv0 \
> -      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
> -  '';
> +  postFixup =
> +    if stdenv.hostPlatform.isLinux then

oh cool, didn't know about `lib.optionalString`
