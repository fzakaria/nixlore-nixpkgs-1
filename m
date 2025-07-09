From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] milkytracker: 1.05.01 -> 1.06
Date: Wed, 09 Jul 2025 17:12:51 +0000
Message-ID: <423482.rc2195535670@nixpkgs.nixlore.dev>
In-Reply-To: <423482.rc2195505582@nixpkgs.nixlore.dev>
References: <423482@nixpkgs.nixlore.dev> <423482.rc2195505582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423482#discussion_r2195535670
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/milkytracker/package.nix b/pkgs/by-name/mi/milkytracker/package.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
>      install -Dm644 $src/resources/milkytracker.desktop $out/share/applications/milkytracker.desktop
>      install -Dm644 $src/resources/pictures/carton.png $out/share/pixmaps/milkytracker.png
> -    install -Dm644 $src/resources/org.milkytracker.MilkyTracker.metainfo.xml $out/share/appdata/org.milkytracker.MilkyTracker.metainfo.xml
> +    install -Dm644 resources/org.milkytracker.MilkyTracker.metainfo.xml $out/share/appdata/org.milkytracker.MilkyTracker.metainfo.xml

> Is this change intentional?

Yes.

> If yes, why is it needed

The file gets generated in the build directory now: https://github.com/milkytracker/MilkyTracker/commit/a0fded90ebec15ce0d3b8309499e6e5d9d9a9718

> should the above 2 be changed too?

Nope, those are not generated from templates and already exist correctly in the source download.
