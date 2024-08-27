From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Tue, 27 Aug 2024 21:34:27 +0000
Message-ID: <264126.rc1733551307@nixpkgs.nixlore.dev>
In-Reply-To: <264126.rc1729869430@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.rc1729869430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1733551307
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -129,7 +148,8 @@ stdenv.mkDerivation rec {
>      homepage = "https://www-fourier.ujf-grenoble.fr/~parisse/giac.html";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux ++ (optionals (!enableGUI) platforms.darwin);
> -    broken = stdenv.isDarwin && stdenv.isAarch64;
> +    # still failing 2 testcases; see https://github.com/NixOS/nixpkgs/pull/264126
> +    # broken = stdenv.isDarwin && stdenv.isAarch64;

Hopefully with the push upstream to officially support macOS, the jank codepaths in `pari.cc.old` will be dropped and this is no longer an issue.
