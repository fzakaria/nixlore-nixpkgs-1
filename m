From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv/ndk-bundle: fix auto-patching and mandate its success.
Date: Thu, 04 Jan 2024 07:57:09 +0000
Message-ID: <278658.rc1441438200@nixpkgs.nixlore.dev>
In-Reply-To: <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
References: <278658@nixpkgs.nixlore.dev> <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278658#discussion_r1441438200
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -11,22 +11,37 @@ deployAndroidPackage rec {
> [...]
> +  buildInputs = lib.optionals (os == "linux") [
> +    pkgs.stdenv.cc.cc.lib
> +    pkgs.zlib
> +
> +    # Python module dependencies.
> +    pkgs.bzip2
> +    pkgs.libxcrypt-legacy
> +    pkgs.ncurses5

I don't think these were ever patched, but also are probably relevant only to `lldb`?
