From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 29 Aug 2024 02:01:32 +0000
Message-ID: <331011.rc1735472569@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1734363928@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1734363928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1735472569
X-GitHub-Login: RossComputerGuy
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

Done
