From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 115-unstable-2023-11-13 -> 115-unstable-2024-02-17
Date: Fri, 23 Feb 2024 13:02:43 +0000
Message-ID: <290063.rc1500632125@nixpkgs.nixlore.dev>
In-Reply-To: <290063.rc1499820598@nixpkgs.nixlore.dev>
References: <290063@nixpkgs.nixlore.dev> <290063.rc1499820598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290063#discussion_r1500632125
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/higan/default.nix b/pkgs/applications/emulators/bsnes/higan/default.nix
> @@ -71,14 +70,34 @@ stdenv.mkDerivation rec {
> [...]
> +      then "linux"
> +      else if stdenv.isDarwin
> +      then "macos"
> +      else if stdenv.isBSD
> +      then "bsd"
> +      else if stdenv.isWindows
> +      then "windows"
> +      else throw "Unknown platform for higan: ${stdenv.hostPlatform.system}";

It would require more special cases, like `{aarch-64,x86,...}-{darwin,linux,freebsd,openbsd...}`.
