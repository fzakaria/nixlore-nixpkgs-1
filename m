From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 15:07:23 +0000
Message-ID: <343919.rc1773556399@nixpkgs.nixlore.dev>
In-Reply-To: <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1773556399
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  env = {
> +    NIX_LDFLAGS = "-lxml2 -L${lib.getLib (libxml2.override { enableHttp = true; })}/lib";
> +    NIX_CFLAGS_COMPILE =
> +      lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration "
> +      + lib.optionalString (
> +        stdenv.isDarwin && lib.versionOlder darwin.apple_sdk.MacOSX-SDK.version "13.3"
> +      ) "-D__LAPACK_int=int";

Nicely done! 😃👍
