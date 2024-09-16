From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: 246.10 -> 255.5
Date: Mon, 16 Sep 2024 10:04:01 +0000
Message-ID: <342236.rc1760863090@nixpkgs.nixlore.dev>
In-Reply-To: <342236.rc1760784545@nixpkgs.nixlore.dev>
References: <342236@nixpkgs.nixlore.dev> <342236.rc1760784545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342236#discussion_r1760863090
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -48,12 +55,41 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-amqXP12mLtrkWuAURb3/aoQeeTSRYlYqL2q2zrKbhxk=";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/strerror_r_1.patch";
> +      hash = "sha256-tVUlmPValUPApqRX+Cqkzn7bkIILYSuCouvgRsdl9XE=";
> +    })
> +    (fetchurl {
> +      url = "https://github.com/chimera-linux/cports/raw/49d65fe38be815b9918a15ac2d2ff2b123fc559a/main/elogind/patches/xxx-musl-fixes.patch";

Yes, good point.  I've switched to using OpenEmbedded's patches for most of the stuff we needed from this, because those use proper Glibc conditionals and don't just delete stuff.  This patch is now only used for a couple of things where patches written for systemd wouldn't apply, and those remaining changes should all be portable without any reduction in functionality (it's like adding missing includes and stuff).
