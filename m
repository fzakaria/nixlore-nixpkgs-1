From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: unbreak on darwin
Date: Fri, 20 Oct 2023 08:05:58 +0000
Message-ID: <262081.rc1366622553@nixpkgs.nixlore.dev>
In-Reply-To: <262081.patch.e59b866c4eed@nixpkgs.nixlore.dev>
References: <262081@nixpkgs.nixlore.dev> <262081.patch.e59b866c4eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262081#discussion_r1366622553
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -54,9 +54,15 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    cp -R ${electron}/Applications/Electron.app Electron.app
> +    chmod -R u+w Electron.app

Why is this required?
