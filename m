From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Sat, 12 Apr 2025 21:29:47 +0000
Message-ID: <397421.rc2040744196@nixpkgs.nixlore.dev>
In-Reply-To: <397421.rc2035942137@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.rc2035942137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2040744196
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  openssl,
> +  perl,
> +  pkg-config,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage rec {

finalAttrs makes the package easier to override and doesn't expose everything inside the attrset to the current scope, so yes it is preferred in this case. The reason most rust packages still use rec is because buildRustPackage only recently added support for finalAttrs.
