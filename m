From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: add darwin support
Date: Sun, 13 Oct 2024 07:45:04 +0000
Message-ID: <348165.rc1798131571@nixpkgs.nixlore.dev>
In-Reply-To: <348165.patch.94efc3271543@nixpkgs.nixlore.dev>
References: <348165@nixpkgs.nixlore.dev> <348165.patch.94efc3271543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348165#discussion_r1798131571
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/signal-desktop-darwin.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, lib, fetchurl, _7zz }:
> +stdenv.mkDerivation rec {
> +  pname = "signal-desktop";
> +  version = "7.28.0";
> +
> +  src = fetchurl {
> +    url = "https://updates.signal.org/desktop/${pname}-mac-universal-${version}.dmg";

Please don't re-use `pname`.

Using `pname` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
