From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.11.4 -> 1.0.1
Date: Sun, 12 Jan 2025 13:56:57 +0000
Message-ID: <372862.rc1912457809@nixpkgs.nixlore.dev>
In-Reply-To: <372862.rc1912366308@nixpkgs.nixlore.dev>
References: <372862@nixpkgs.nixlore.dev> <372862.rc1912366308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372862#discussion_r1912457809
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
> @@ -16,15 +16,20 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +let
> +  version = "1.0.1";
> +  # macFUSE needs to be installed for the test to succeed on Darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +in
> +stdenv.mkDerivation {

Thank you, it has been replaced with `finalAttrs` pattern.
