From: "JustCoderdev" <JustCoderdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: armeabi-v7a-24_r07 due to incorrect hash
Date: Tue, 15 Jul 2025 06:55:28 +0000
Message-ID: <317057.c3072269665@nixpkgs.nixlore.dev>
In-Reply-To: <317057@nixpkgs.nixlore.dev>
References: <317057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317057#issuecomment-3072269665
X-GitHub-Login: JustCoderdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `repo.json` in <https://github.com/NixOS/nixpkgs/blob/fe51d34885f7b5e3e7b59572796e1bcb427eccb1/pkgs/development/mobile/androidenv/repo.json> should be updated on line 5748 for the armeabi-v7a version 24 with a new sha1 (`3454546b4eed2d6c3dd06d47757d6da9f4176033`)

For the moment I just downloaded `emulate-app.nix` and all dependency files and updated the `repo.json` manually

this is my `default.nix`
```nixos
with import <nixpkgs> { };

let
	meta = {
		homepage = "https://developer.android.com/tools";
		description = "Android SDK tools, packaged in Nixpkgs";
		license = lib.licenses.unfree;
		platforms = lib.platforms.all;
		teams = [ lib.teams.android ];
	};
	composeAndroidPackages = pkgs.callPackage ./androidenv/compose-android-packages.nix { inherit meta; licenseAccepted = true; };
	emulateApp = pkgs.callPackage ./androidenv/emulate-app.nix { inherit composeAndroidPackages meta; };
in

# androidenv.emulateApp
emulateApp {
	name = "emulate-app";
	platformVersion = "24";
	abiVersion = "armeabi-v7a"; # mips, x86, x86_64, armeabi-v7a
	systemImageType = "default";
}
```
