From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: add mount feature
Date: Fri, 15 Aug 2025 10:25:56 +0000
Message-ID: <364725.rc2278759180@nixpkgs.nixlore.dev>
In-Reply-To: <364725.patch.9411f51a06af@nixpkgs.nixlore.dev>
References: <364725@nixpkgs.nixlore.dev> <364725.patch.9411f51a06af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364725#discussion_r2278759180
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
> @@ -20,13 +23,19 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-Nhm6xn7Upc9m+sTU9Pw3NGdpvwHvb4JGN6CQuMykILo=";
>  
> +  buildFeatures = lib.lists.optional stdenv.hostPlatform.isUnix "mount";

I would say leave it up to the user to override the feature unless it is enabled by default.
