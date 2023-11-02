From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Thu, 02 Nov 2023 09:19:08 +0000
Message-ID: <263082.rc1379803535@nixpkgs.nixlore.dev>
In-Reply-To: <263082.rc1372381784@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.rc1372381784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1379803535
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cracklib/default.nix b/pkgs/development/libraries/cracklib/default.nix
> @@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-yosEmjwtOyIloejRXWE3mOvHSOOVA4jtomlN5Qe6YCA=";
>    };
>  
> -  nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.cracklib;
> +  nativeBuildInputs = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) cracklib;

> This goes against your comment below about using `buildPackages` in `nativeBuildInputs`.

Indeed!  Nice catch.  If this PR were merged CI would have caught that.

The patch above should, in addition to the changes it makes, also delete the `buildPackages.` before `cracklib`.
