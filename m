From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Sun, 15 Jun 2025 02:07:01 +0000
Message-ID: <414036.rc2147401316@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2147387646@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2147387646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2147401316
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
>      "CXXFLAGS=-std=c++14"
>    ];
>  
> +  # Needed for cross compilation to avoid check errors
> +  # https://github.com/NixOS/nixpkgs/issues/413910
> +  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [

> you'll need to figure out how to get atf to use the cross-compiled bash in those places. maybe as simple as setting `strictDeps = true;` and adding `buildInputs = [ bash ]`.

ATF already sets `strictDeps = true`. You’ll probably also need to manually `patchShebangs --host` both `$out/bin` and `$out/libexec`.
