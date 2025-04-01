From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: Move to by-name
Date: Tue, 01 Apr 2025 21:06:54 +0000
Message-ID: <395192.rc2023678577@nixpkgs.nixlore.dev>
In-Reply-To: <395192.patch.483c48d27ba5@nixpkgs.nixlore.dev>
References: <395192@nixpkgs.nixlore.dev> <395192.patch.483c48d27ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395192#discussion_r2023678577
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bz/bzflag/package.nix b/pkgs/by-name/bz/bzflag/package.nix
> @@ -10,20 +11,19 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "bzflag";
>    version = "2.4.30";
>  
>    src = fetchurl {
> -    url = "https://download.bzflag.org/${pname}/source/${version}/${pname}-${version}.tar.bz2";
> +    url = "https://download.bzflag.org/${finalAttrs.pname}/source/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

use of pname like this is discouraged. let's fix it while we're at it.
