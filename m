From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: fix cross-compilation
Date: Sun, 20 Oct 2024 21:06:07 +0000
Message-ID: <347901.rc1807943137@nixpkgs.nixlore.dev>
In-Reply-To: <347901.rc1807942500@nixpkgs.nixlore.dev>
References: <347901@nixpkgs.nixlore.dev> <347901.rc1807942500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347901#discussion_r1807943137
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  postPhases = [ "postPatchelf" ];
> +  postPhases = lib.optionals (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) [ "postPatchelf" ];
>    postPatchelf = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''

Done!
