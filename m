From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] scalar: init at 0.1.188
Date: Fri, 09 May 2025 11:16:59 +0000
Message-ID: <404242.rc2081466881@nixpkgs.nixlore.dev>
In-Reply-To: <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev> <404242.patch.2043e9516d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242#discussion_r2081466881
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  makeWrapper,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  electron,
> +  dpkg,
> +}:
> +
> +stdenv.mkDerivation rec {

Consider using the `finalAttrs` pattern to remove the use `rec` and improve the flexibility when overriding, see:
- #315337
