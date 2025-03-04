From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dissent: 0.0.31 -> 0.0.32
Date: Tue, 04 Mar 2025 09:03:29 +0000
Message-ID: <386952.patch.5c328dc4f540@nixpkgs.nixlore.dev>
In-Reply-To: <386952@nixpkgs.nixlore.dev>
References: <386952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386952/commits/5c328dc4f5408878a3edf2c5c1f768f7151a743e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/diamondburned/dissent/compare/v0.0.31...v0.0.32
Changelog: https://github.com/diamondburned/dissent/releases/tag/v0.0.32
---
 pkgs/by-name/di/dissent/package.nix | 32 ++++++++---------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/di/dissent/package.nix b/pkgs/by-name/di/dissent/package.nix
index 0854e9bd20a4..fc5297d95afa 100644
--- a/pkgs/by-name/di/dissent/package.nix
+++ b/pkgs/by-name/di/dissent/package.nix
@@ -1,6 +1,5 @@
 {
   buildGoModule,
-  fetchFromGitLab,
   fetchFromGitHub,
   gobject-introspection,
   gst_all_1,
@@ -14,28 +13,15 @@
   wrapGAppsHook4,
 }:
 
-let
-  libspelling_2_1 = libspelling.overrideAttrs {
-    version = "0.2.1";
-
-    src = fetchFromGitLab {
-      domain = "gitlab.gnome.org";
-      owner = "GNOME";
-      repo = "libspelling";
-      rev = "refs/tags/0.2.1";
-      hash = "sha256-0OGcwPGWtYYf0XmvzXEaQgebBOW/6JWcDuF4MlQjCZQ=";
-    };
-  };
-in
 buildGoModule rec {
   pname = "dissent";
-  version = "0.0.31";
+  version = "0.0.32";
 
   src = fetchFromGitHub {
     owner = "diamondburned";
     repo = "dissent";
-    rev = "v${version}";
-    hash = "sha256-mI0rZ7w2a6fzELYRHgeekTWYDaQGcDYectRWUdOmlYc=";
+    tag = "v${version}";
+    hash = "sha256-6ZUJp4pW+rbV+2TJ9H69kThc5zzDFG5KjGRHVwFS76Q=";
   };
 
   nativeBuildInputs = [
@@ -56,7 +42,7 @@ buildGoModule rec {
     sound-theme-freedesktop
     # gotk4-spelling fails to build with libspelling >= 0.3.0
     # https://github.com/diamondburned/gotk4-spelling/issues/1
-    libspelling_2_1
+    libspelling
     gtksourceview5
   ];
 
@@ -70,17 +56,17 @@ buildGoModule rec {
     install -D -m 444 -t $out/share/dbus-1/services nix/so.libdb.dissent.service
   '';
 
-  vendorHash = "sha256-JISIS8k/veBAqZ0DlxVBrc+25IVM6BpY4eE5uxsjo+Y=";
+  vendorHash = "sha256-cA+rD7mbTYE+LqdLFFV8Li65wL2B5cUFwxWsMwNMRQg=";
 
-  meta = with lib; {
-    description = "A third-party Discord client designed for a smooth, native experience (formerly gtkcord4)";
+  meta = {
+    description = "Third-party Discord client designed for a smooth, native experience (formerly gtkcord4)";
     homepage = "https://github.com/diamondburned/dissent";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Plus
       cc0
     ];
     mainProgram = "dissent";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       hmenke
       urandom
       aleksana
