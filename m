From: "dragonblade316" <dragonblade316@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Cascadeur
Date: Mon, 20 Nov 2023 00:05:28 +0000
Message-ID: <268606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268606
X-GitHub-Login: dragonblade316
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

In a nutshell, Cascadeur handles all the annoying parts of animation. It takes care of physics and has an AI that assists with posing. It's a useful software to animate things quickly. However, it is proprietary and the free tier is somewhat limited. But it is still a useful tool.

**Things I tried**
I attempted to package it myself but I am fairly new to nix packaging and it was beyond my ability. I was attempting to package it with autopatchelfhook but this did not work too well. Here is the list of packages I ended up using: 

glib libGL blas libxcb xcbutilkeysyms xcbutilrenderutil libxkbcommonlibkrb5 xcbutilwm xcbutilwm xcbutilimage freetype fontconfig dbus qtbase libsForQt5.qt5.qtbase libsForQt5.qt3d libsForQt5.qt5.qtgamepad libsForQt5.qt5.qtxmlpatterns libsForQt5.qt5.qtremoteobjects readline libffi_3_3 db libxcrypt-legacy libtirpc gdbm
(libnsl.overrideAttrs {
 	version = "1.2.0";
	src = fetchFromGitHub {
		owner = "thkukuk";
		repo = "libnsl";
		rev = "v1.2.0";
		sha256 = "sha256-C+mPG0nWiNleHctQLAbMR00PKxMJVqRlUtED+BjEH7I=";
	};
});

Some of these are probably redundant but it will hopefully be a good starting point.

**Metadata**

* homepage URL: https://www.cascadeur.com/
* source URL: https://cdn.cascadeur.com/builds/linux/64/cascadeur-linux.tgz
* license: unfree
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268606
