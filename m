From: "Yuchen He" <yuchenhe126@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] railway-travel: remove package due to duplication
Date: Mon, 01 Apr 2024 16:05:55 +0000
Message-ID: <300729.patch.b4f1d8c1d0ac@nixpkgs.nixlore.dev>
In-Reply-To: <300729@nixpkgs.nixlore.dev>
References: <300729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300729/commits/b4f1d8c1d0acac61e41ce6089cada393ea3278d9
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen He <yuchenhe126@gmail.com>
---
 pkgs/by-name/ra/railway-travel/package.nix | 76 ----------------------
 1 file changed, 76 deletions(-)
 delete mode 100644 pkgs/by-name/ra/railway-travel/package.nix

diff --git a/pkgs/by-name/ra/railway-travel/package.nix b/pkgs/by-name/ra/railway-travel/package.nix
deleted file mode 100644
index be09a63e6dd0..000000000000
--- a/pkgs/by-name/ra/railway-travel/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cargo,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook4,
-  cairo,
-  gdk-pixbuf,
-  glib,
-  gtk4,
-  libadwaita,
-  pango,
-  darwin,
-}:
-stdenv.mkDerivation rec {
-  pname = "railway-travel";
-  version = "2.4.0";
-
-  src = fetchFromGitLab {
-    owner = "schmiddi-on-mobile";
-    repo = "railway";
-    rev = version;
-    hash = "sha256-2iLxErEP0OG+BcG7fvJBzNjh95EkNoC3NC7rKxPLhYk=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src;
-    name = "${pname}-${version}";
-    hash = "sha256-yalFC7Pw9rq1ylLwoxLi4joTyjQsZJ/ZC61GhTNc49w=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    cargo
-    meson
-    ninja
-    pkg-config
-    rustPlatform.cargoSetupHook
-    rustc
-    wrapGAppsHook4
-  ];
-
-  buildInputs =
-    [
-      cairo
-      gdk-pixbuf
-      glib
-      gtk4
-      libadwaita
-      pango
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      darwin.apple_sdk.frameworks.Foundation
-      darwin.apple_sdk.frameworks.Security
-    ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [ "-Wno-error=incompatible-function-pointer-types" ]
-  );
-
-  meta = with lib; {
-    description = "Find all your travel information";
-    homepage = "https://gitlab.com/schmiddi-on-mobile/railway";
-    changelog = "https://gitlab.com/schmiddi-on-mobile/railway/-/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ lilacious ];
-    mainProgram = "diebahn";
-    platforms = platforms.all;
-  };
-}
