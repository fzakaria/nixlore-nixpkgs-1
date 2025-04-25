From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrock: init at 1.1.2
Date: Fri, 25 Apr 2025 20:45:17 +0000
Message-ID: <393275.rc2060863672@nixpkgs.nixlore.dev>
In-Reply-To: <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev> <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275#discussion_r2060863672
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrock/package.nix b/pkgs/by-name/xr/xrock/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  libusb1,
> +  pkg-config,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

Let's use the `finalAttrs` pattern here, to have better overrid-ability, see:
- #315337
