From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] newt, python3Packages.snack: fix darwin linking
Date: Fri, 28 Feb 2025 05:25:12 +0000
Message-ID: <385725.rc1974801347@nixpkgs.nixlore.dev>
In-Reply-To: <385725.patch.cb1a729adc6c@nixpkgs.nixlore.dev>
References: <385725@nixpkgs.nixlore.dev> <385725.patch.cb1a729adc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385725#discussion_r1974801347
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
> @@ -32,24 +33,26 @@ stdenv.mkDerivation rec {
> [...]
>      unset CPP
>    '';
>  
> -  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> -    "--disable-nls"
> -  ];
> -
>    makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

`--disable-nls` can be removed now as the required gettext is added for darwin.
