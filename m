From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 01:53:35 +0000
Message-ID: <368017.rc1898774099@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898290673@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898290673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898774099
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  vulkan-loader,
> +  xorg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opengamepadui";
> +  version = "0.35.1";
> +  withDebug = false;

IIUC `overrideAttrs` is preferred. The issue with having it as a function parameter is that if an overlay adds a package called, e.g., `withDebug`, this can cause some weird issues. This _has_ happened before, although I don't have a reference to it.
