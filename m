From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, texinfo: Remove spurious xz
Date: Sun, 26 May 2024 11:52:11 +0000
Message-ID: <314670.rc1615172350@nixpkgs.nixlore.dev>
In-Reply-To: <314670.rc1615162411@nixpkgs.nixlore.dev>
References: <314670@nixpkgs.nixlore.dev> <314670.rc1615162411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314670#discussion_r1615172350
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>    nativeBuildInputs = [
>      xz
> -    xz.bin
> +    (lib.getBin xz)

Similar to the other `xz.bin` this seems to have been introduced as part of #7701 in 2014:
https://github.com/NixOS/nixpkgs/commit/4dccb224c584194e964b5fbef5fe2cee28c57803#diff-a05908b6eefb0d3630d5d06934fbfb4f0294382eeefef4438d9facb44a5bc291
