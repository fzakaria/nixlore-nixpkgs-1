From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soci: fix darwin build
Date: Fri, 22 Dec 2023 12:00:07 +0000
Message-ID: <275884.rc1434998053@nixpkgs.nixlore.dev>
In-Reply-To: <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
References: <275884@nixpkgs.nixlore.dev> <275884.patch.c1a504fbdb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275884#discussion_r1434998053
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/soci/default.nix b/pkgs/development/libraries/soci/default.nix
> @@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>    ] ++ lib.optionals stdenv.isDarwin (
> -    darwin.apple_sdk_11_0.frameworks.Kerberos
> +    builtins.attrValues {

@wegank with this it passes. Is it preferrable to have it this way or declare this input via `darwin_kerberos = builtins.attValues...` before `stdenv.mkDerivation` via `let`?
