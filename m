From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Wed, 09 Apr 2025 09:03:24 +0000
Message-ID: <391562.rc2034846183@nixpkgs.nixlore.dev>
In-Reply-To: <391562.rc2034812881@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev> <391562.rc2034812881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#discussion_r2034846183
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -105,6 +105,7 @@ stdenv.mkDerivation rec {
>        ))
>        (lib.withFeature ncursesSupport "ncursesw")
>        (lib.withFeature systemdSupport "systemd")
> +      (lib.withFeatureAs systemdSupport "sysusersdir" "${placeholder "bin"}/lib/sysusers.d")

https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html

https://www.freedesktop.org/software/systemd/man/latest/sysusers.d.html

I'd guess out is correct, considering that's where we put tmpfiles.d.
