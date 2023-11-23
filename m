From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2, http-parser: Fix Windows Build
Date: Thu, 23 Nov 2023 10:28:18 +0000
Message-ID: <269326.rc1403188352@nixpkgs.nixlore.dev>
In-Reply-To: <269326.patch.966e7af193c8@nixpkgs.nixlore.dev>
References: <269326@nixpkgs.nixlore.dev> <269326.patch.966e7af193c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269326#discussion_r1403188352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -21,18 +22,35 @@ stdenv.mkDerivation rec {
> [...]
> -  makeFlags = [ "DESTDIR=" "PREFIX=$(out)" ];
> +
> +  makeFlags = [
> +    "DESTDIR=" "PREFIX=$(out)"
> +  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
> +    "Platform=wine"
> +    "SOEXT=dll"
> +    "BINEXT=.exe"

Stupid question: We should use stdenv.hostPlatform.extensions.executable here, do we?
