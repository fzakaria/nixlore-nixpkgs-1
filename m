From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Fri, 19 Apr 2024 16:47:13 +0000
Message-ID: <298561.rc1572652224@nixpkgs.nixlore.dev>
In-Reply-To: <298561.rc1572642975@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.rc1572642975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1572652224
X-GitHub-Login: Yarny0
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

I lean towards no: `libitff_t` is a purely "nixpkgs-internal" name.  We have to use it as we have to use a unique name within all packages.  This `pname` is not needed to be unique and can be anything.  It should be as close to the upstream name as possible (the attribute name also, but it can't be used twice).

Unfortunatelly, I haven't see any -- more or less official -- name of the forked library ... up to `libitff`, which is even the second-level domain.

This is not a strong opinion, changing this certainly wouldn't do any technical harm.  We do you think?
