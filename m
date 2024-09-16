From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: 246.10 -> 255.5
Date: Mon, 16 Sep 2024 09:06:15 +0000
Message-ID: <342236.rc1760784135@nixpkgs.nixlore.dev>
In-Reply-To: <342236.patch.b3d4a78413bd@nixpkgs.nixlore.dev>
References: <342236@nixpkgs.nixlore.dev> <342236.patch.b3d4a78413bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342236#discussion_r1760784135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -48,12 +55,41 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchurl {
> +      url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/strerror_r.patch";
> +      hash = "sha256-amqXP12mLtrkWuAURb3/aoQeeTSRYlYqL2q2zrKbhxk=";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/strerror_r_1.patch";
> +      hash = "sha256-tVUlmPValUPApqRX+Cqkzn7bkIILYSuCouvgRsdl9XE=";
> +    })

I don't understand the upstream-status trailer in those. musl specific patches are not upstream relevant for a program that support musl? That doesn't really make sense
