From: "vcele" <101071881+Vcele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixing formatting
Date: Thu, 04 Jul 2024 14:30:11 +0000
Message-ID: <324571.patch.b578a04cbf21@nixpkgs.nixlore.dev>
In-Reply-To: <324571@nixpkgs.nixlore.dev>
References: <324571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324571/commits/b578a04cbf2187d79dd0b5844e5a29a02bc2c286
X-GitHub-Login: Vcele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/proxtx-clipper/default.nix          | 23 ++++++++-----------
 .../make-desktopitem/default.nix              |  5 ++--
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/audio/proxtx-clipper/default.nix b/pkgs/applications/audio/proxtx-clipper/default.nix
index 9eca08e018bd..db60f144fc37 100644
--- a/pkgs/applications/audio/proxtx-clipper/default.nix
+++ b/pkgs/applications/audio/proxtx-clipper/default.nix
@@ -1,11 +1,12 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, cmake
-, libopus
-, pkg-config
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  libopus,
+  pkg-config,
+  stdenv,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage {
@@ -32,11 +33,7 @@ rustPlatform.buildRustPackage {
     pkg-config
   ];
 
-  buildInputs = [
-    libopus
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-  ];
+  buildInputs = [ libopus ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
   # Changing the name of the binary to proxtx-clipper
   postInstall = ''
diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index ccceb23256b6..9cae8204c6a8 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -108,11 +108,12 @@ let
   renderAction = name: attrs: renderSection "Desktop Action ${name}" (preprocessAction attrs);
   actionsRendered = lib.mapAttrsToList renderAction actions;
 
+  extension = if type == "Directory" then "directory" else "desktop";
   content = [ mainSectionRendered ] ++ actionsRendered;
 in
 writeTextFile {
-  name = "${name}.desktop";
-  destination = "/share/applications/${name}.desktop";
+  name = "${name}.${extension}";
+  destination = "/share/applications/${name}.${extension}";
   text = builtins.concatStringsSep "\n" content;
   checkPhase = ''${buildPackages.desktop-file-utils}/bin/desktop-file-validate "$target"'';
 })
