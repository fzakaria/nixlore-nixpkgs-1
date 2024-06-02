From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.25.1
Date: Sun, 02 Jun 2024 19:35:06 +0000
Message-ID: <316452.rc1623640155@nixpkgs.nixlore.dev>
In-Reply-To: <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
References: <316452@nixpkgs.nixlore.dev> <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316452#discussion_r1623640155
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "stash";
> +  version = "0.25.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-linux";
> +    sha256 = "sha256-Rb4x6iKx6T9NPuWWDbNaz+35XPzLqZzSm0psv+k2Gw4=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
