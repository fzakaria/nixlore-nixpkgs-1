From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Fri, 19 Apr 2024 18:58:58 +0000
Message-ID: <298561.rc1572792012@nixpkgs.nixlore.dev>
In-Reply-To: <298561.rc1572642975@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.rc1572642975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1572792012
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/libtiff_t.nix b/pkgs/development/libraries/libtiff/libtiff_t.nix
> @@ -0,0 +1,73 @@
> [...]
> +, zlib
> +}:
> +
> +# This is a fork created by the hylafaxplus developer to
> +# restore tools dropped by original libtiff in version 4.6.0.
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libtiff";

`pname` is part of the storage path and having it unique can help with debugging. You can immediately see if storage path belongs to original `libtiff` or to fork. It can be very confusing if your closure depends on both - it can look as a bug without knowing the details.
