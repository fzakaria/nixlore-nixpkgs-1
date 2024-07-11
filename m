From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Thu, 11 Jul 2024 13:44:33 +0000
Message-ID: <283874.rc1674044823@nixpkgs.nixlore.dev>
In-Reply-To: <283874@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1674044823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -53,12 +53,15 @@
> [...]
> +
>  # Extra preferences
>  , extraPrefs ? ""
>  }:
>  
>  let
> -  libPath = lib.makeLibraryPath (
> +  libPath = if stdenv.isLinux then lib.makeLibraryPath (

Use `lib.optionalString`
