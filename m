From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] perlPackages.(various): fix strictDeps / cross build
Date: Tue, 14 Jan 2025 14:39:09 +0000
Message-ID: <371816.rc1914938018@nixpkgs.nixlore.dev>
In-Reply-To: <371816.rc1914052750@nixpkgs.nixlore.dev>
References: <371816@nixpkgs.nixlore.dev> <371816.rc1914052750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371816#discussion_r1914938018
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10230,6 +10236,8 @@ with self; {
>        description = "Locate per-dist and per-module shared files";
>        homepage = "https://metacpan.org/release/File-ShareDir";
>        license = with lib.licenses; [ artistic1 gpl1Plus ];
> +      # Can't load module IO, dynamic loading not available in this perl.
> +      broken = stdenv.hostPlatform != stdenv.buildPlatform;

Done. Don't really know how to test it however.
