From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3: 4.23 -> 4.24
Date: Tue, 12 Nov 2024 15:40:53 +0000
Message-ID: <355441.rc1838327643@nixpkgs.nixlore.dev>
In-Reply-To: <355441.rc1838312204@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev> <355441.rc1838312204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441#discussion_r1838327643
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -1,40 +1,98 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "i3";
> -  version = "4.23";
> +  version = "4.24";
>  
>    src = fetchurl {
> -    url = "https://i3wm.org/downloads/${pname}-${version}.tar.xz";

I think we fetch the tarball from the website because i3 was using autotools in the past. It has migrated to meson, so we probably can now. I'll check.
