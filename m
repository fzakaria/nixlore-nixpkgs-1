From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 28 Aug 2024 09:53:55 +0000
Message-ID: <331011.rc1734363928@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1734363928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -84,14 +84,13 @@ python3.pkgs.buildPythonApplication rec {
>      # Fix extraframework lookup on case-sensitive APFS.
>      # https://github.com/mesonbuild/meson/pull/13038
>      ./007-case-sensitive-fs.patch
> -
> +  ] ++ lib.optionals (stdenv.cc.isZig) [

We should probably make this unconditional to prevent that it doesn't apply anymore with the next meson update and no one notices it.
