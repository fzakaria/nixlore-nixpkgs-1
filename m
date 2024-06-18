From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix sndioSupportFlag and evdevSupport flags
Date: Tue, 18 Jun 2024 14:03:49 +0000
Message-ID: <320789.rc1644527818@nixpkgs.nixlore.dev>
In-Reply-To: <320789.rc1644508183@nixpkgs.nixlore.dev>
References: <320789@nixpkgs.nixlore.dev> <320789.rc1644508183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320789#discussion_r1644527818
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
> @@ -150,9 +150,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    mesonFlags =
>      (lib.mapAttrsToList lib.mesonEnable {
> -      "cava" = cavaSupport;
> +      # NOTE: cava subproject requires sndio to build
> +      "cava" = cavaSupport && sndioSupport;

@eclairevoyant Thanks for the suggestion, implemented it in latest push.
