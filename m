From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel.sizedLogo: fix and enable strictDeps
Date: Sun, 13 Apr 2025 18:45:54 +0000
Message-ID: <398368.rc2041185222@nixpkgs.nixlore.dev>
In-Reply-To: <398368.rc2041177620@nixpkgs.nixlore.dev>
References: <398368@nixpkgs.nixlore.dev> <398368.rc2041177620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398368#discussion_r2041185222
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/octave/default.nix b/pkgs/applications/editors/jupyter-kernels/octave/default.nix
> @@ -51,13 +51,14 @@ rec {
> [...]
> +      nativeBuildInputs = [ imagemagick ];
> +      strictDeps = true;
>  
>        dontConfigure = true;
>        dontInstall = true;
>  
>        buildPhase = ''
> -        convert ./libgui/src/icons/octave/128x128/logo.png -resize ${size}x${size} $out

Might be better to just convert this to `runCommand` instead?
