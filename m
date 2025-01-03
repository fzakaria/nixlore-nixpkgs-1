From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix build with gcc14
Date: Fri, 03 Jan 2025 14:36:17 +0000
Message-ID: <370260.rc1901843101@nixpkgs.nixlore.dev>
In-Reply-To: <370260.patch.e230ac0a3c81@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev> <370260.patch.e230ac0a3c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260#discussion_r1901843101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcfldd/package.nix b/pkgs/by-name/dc/dcfldd/package.nix
> @@ -4,15 +4,23 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "dcfldd";
>    version = "1.3.4-1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/dcfldd/dcfldd-${version}.tar.gz";
> +    url = "mirror://sourceforge/dcfldd/dcfldd-${finalAttrs.version}.tar.gz";

Let’s switch to the https://github.com/resurrecting-open-source-projects/dcfldd fork, as used by Debian, which seems to have fixed these issues (and presumably many others).
