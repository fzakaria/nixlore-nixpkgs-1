From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] feat(bats): bats-libs add pre/postinstall hook and use finalAttrs, update bats-file to 0.4.0 and add bats-detik
Date: Sun, 05 Nov 2023 15:35:33 +0000
Message-ID: <265652.rc1382597553@nixpkgs.nixlore.dev>
In-Reply-To: <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev> <265652.patch.8c747e39cc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652#discussion_r1382597553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
> @@ -47,6 +47,29 @@
> [...]
> +  bats-detik = stdenv.mkDerivation rec {
> +    pname = "bats-detik";
> +    version = "1.2.1";
> +    src = fetchFromGitHub {
> +      owner = "bats-core";
> +      repo = "bats-detik";
> +      rev = "v${version}";
> +      sha256 = "sha256-2BEIqRSc21oPjd9BgTLg5mGyAdNJYA2b7gZe7Nj2dks=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
