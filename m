From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: fix build on x86_64-darwin
Date: Wed, 12 Jun 2024 17:16:09 +0000
Message-ID: <319273.rc1636835049@nixpkgs.nixlore.dev>
In-Reply-To: <319273.patch.f1f5d46e64e0@nixpkgs.nixlore.dev>
References: <319273@nixpkgs.nixlore.dev> <319273.patch.f1f5d46e64e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319273#discussion_r1636835049
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -357,9 +354,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      tests = {
>        inherit (nixosTests) mpv;
>  
> -      version = testers.testVersion {
> -        package = finalAttrs.finalPackage;
> -      };
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };

Split this in another commit.
