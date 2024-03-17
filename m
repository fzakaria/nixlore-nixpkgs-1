From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Sun, 17 Mar 2024 00:43:28 +0000
Message-ID: <279638.c2002210245@nixpkgs.nixlore.dev>
In-Reply-To: <279638@nixpkgs.nixlore.dev>
References: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638#issuecomment-2002210245
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream devs released version 16. Whoo hooo!

https://github.com/hardpixel/systemd-manager/releases/tag/v16

Here is the .nix to make it work on your local machine.

Again, this is not in the main nixpkgs repo. You will have to use this code and follow my "hack"above to get it to run in your local nix install.

Thanks again to @4JX for the original code. 


```nix
{ lib, stdenv, fetchzip, buildPackages }:

stdenv.mkDerivation rec {
	pname = "systemd-manager";
	version = "16";

	src = fetchzip {
		url = "https://github.com/hardpixel/systemd-manager/releases/download/v${version}/systemd-manager-v${version}.zip";
		hash = "sha256-mbo0kSLkFpT71f/E4AJ0rMFLVtsks7u9snc8maMib4U=";
		stripRoot = false;
	};

	passthru = {
		extensionUuid = "systemd-manager@hardpixel.eu";
		extensionPortalSlug = "systemd-manager";
	};

	nativeBuildInputs = [ buildPackages.glib ];

	buildPhase = ''
		runHook preBuild
		if [ -d schemas ]; then
			glib-compile-schemas --strict schemas
		fi
		runHook postBuild
	'';

	installPhase = ''
		runHook preInstall
		mkdir -p $out/share/gnome-shell/extensions
		 cp -r -T . $out/share/gnome-shell/extensions/${passthru.extensionUuid}
		runHook postInstall
	'';

	meta = with lib; {
		description = "GNOME Shell extension to manage systemd services";
		license = licenses.gpl2Plus;
		maintainers = with maintainers; [ ];
		homepage = "https://github.com/hardpixel/systemd-manager";
	};
}
```
