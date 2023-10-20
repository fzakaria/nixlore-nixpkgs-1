From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: unbreak on darwin
Date: Fri, 20 Oct 2023 22:39:13 +0000
Message-ID: <262081.rc1367531498@nixpkgs.nixlore.dev>
In-Reply-To: <262081.patch.e59b866c4eed@nixpkgs.nixlore.dev>
References: <262081@nixpkgs.nixlore.dev> <262081.patch.e59b866c4eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262081#discussion_r1367531498
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -65,6 +71,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/{Applications,bin}
> +    mv dist/mac*/draw.io.app $out/Applications
> +    makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio

`makeWrapper` with no arguments seems a bit strange — why not just a symlink?
