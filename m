From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Tue, 18 Mar 2025 20:33:49 +0000
Message-ID: <387888.rc2001952368@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc2001887034@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc2001887034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2001952368
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  libudev-zero,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

I'm going to push back on this. It is not yet clear that finalAttrs will be officially adopted and moved to treewide. Additionally, it increases eval times.
