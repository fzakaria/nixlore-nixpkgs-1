From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: add conditional webview fix
Date: Tue, 08 Oct 2024 18:48:24 +0000
Message-ID: <346878.rc1792355403@nixpkgs.nixlore.dev>
In-Reply-To: <346878.rc1792318594@nixpkgs.nixlore.dev>
References: <346878@nixpkgs.nixlore.dev> <346878.rc1792318594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346878#discussion_r1792355403
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -115,7 +115,7 @@ let
>  
>    binPath = lib.makeBinPath ([ coreutils glib.dev pciutils procps util-linux ] ++ lib.optional pulseaudioSupport pulseaudio);
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "zoom";
>    version = versions.${system} or throwSystem;

But I would guess it's needed, in case the `meta.platforms` value and the available packages for each system get out of sync...
