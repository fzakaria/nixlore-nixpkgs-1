From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spatialite-gui: rename package and move to pkgs/by-name
Date: Tue, 14 Jan 2025 14:11:40 +0000
Message-ID: <373423.rc1914887849@nixpkgs.nixlore.dev>
In-Reply-To: <373423.rc1913547599@nixpkgs.nixlore.dev>
References: <373423@nixpkgs.nixlore.dev> <373423.rc1913547599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373423#discussion_r1914887849
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12877,7 +12877,7 @@ with pkgs;
>  
>    qmapshack = libsForQt5.callPackage ../applications/gis/qmapshack { };
>  
> -  spatialite_gui = callPackage ../applications/gis/spatialite-gui {
> +  spatialite-gui = callPackage ../by-name/sp/spatialite-gui/package.nix {
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa IOKit;

Thank you. I tested build using nix-community builder and it works fine.
```
$ nix-build --argstr system aarch64-darwin -A spatialite-gui

$ file ./result/bin/spatialite_gui
./result/bin/spatialite_gui: Mach-O 64-bit arm64 executable, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
```
