From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemctl-tui: 0.3.6 -> 0.3.7 + cleaning
Date: Thu, 22 Aug 2024 19:11:52 +0000
Message-ID: <336554.rc1727679460@nixpkgs.nixlore.dev>
In-Reply-To: <336554.patch.fdac5de96c61@nixpkgs.nixlore.dev>
References: <336554@nixpkgs.nixlore.dev> <336554.patch.fdac5de96c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336554#discussion_r1727679460
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemctl-tui/package.nix b/pkgs/by-name/sy/systemctl-tui/package.nix
> @@ -1,30 +1,38 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchCrate,
> +  stdenv,
> +  darwin,
> +  nix-update-script,
> +  testers,
> +  systemctl-tui,

This is crazy to me (passing `sytemctl-tui` into it's own derivation), but I'm seeing it in other packages. Can `finalAttrs` be used to remove this?
