From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clouddrive2: init at 0.7.21
Date: Sat, 19 Oct 2024 08:40:52 +0000
Message-ID: <349204.rc1807247928@nixpkgs.nixlore.dev>
In-Reply-To: <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
References: <349204@nixpkgs.nixlore.dev> <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349204#discussion_r1807247928
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  fetchurl,
> +  makeWrapper,
> +}:
> +let
> +  os = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
> +  arch = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x86_64";
> +in
> +stdenv.mkDerivation rec {

use finalAttrs.
