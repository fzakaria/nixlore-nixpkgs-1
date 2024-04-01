From: "cgmb" <cgmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 01 Apr 2024 18:49:20 +0000
Message-ID: <298388.rc1546713778@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545507973@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545507973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1546713778
X-GitHub-Login: cgmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -100,6 +100,16 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>      })
> +    (fetchpatch {
> +      name = "Improve-hipamd-compat-check.patch";
> +      url = "https://github.com/GZGavinZhao/clr/commit/f52172a0767f88bf386dc615a3354156d023bdb8.patch";
> +      hash = "sha256-kbEeJsQgAxbNfBCPB2Jny4z526UAnIxHNQLGsD2iFvg=";
> +    })
> +    (fetchpatch {
> +      name = "improve-rocclr-isa-compatibility-check.patch";

> Where is this from?

I wrote the patch for Debian.
https://salsa.debian.org/rocm-team/rocm-hipamd/-/blob/debian/5.7.1-3/debian/patches/0025-improve-rocclr-isa-compatibility-check.patch

> Are we allowed to include this?

Yes.
