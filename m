From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trayscale: support Darwin
Date: Sun, 28 Jan 2024 04:10:49 +0000
Message-ID: <284407.patch.4d885a30725a@nixpkgs.nixlore.dev>
In-Reply-To: <284407@nixpkgs.nixlore.dev>
References: <284407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284407/commits/4d885a30725aa62d7ce9e7047ad49e5771b8ab93
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/trayscale/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
index 023b72b88837..061b5a7c0137 100644
--- a/pkgs/applications/networking/trayscale/default.nix
+++ b/pkgs/applications/networking/trayscale/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
 , pkg-config
@@ -7,6 +8,7 @@
 , gtk4
 , gobject-introspection
 , libadwaita
+, darwin
 }:
 
 buildGoModule rec {
@@ -31,7 +33,13 @@ buildGoModule rec {
   ];
 
   nativeBuildInputs = [ pkg-config gobject-introspection wrapGAppsHook4 ];
-  buildInputs = [ gtk4 libadwaita ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ];
 
   # there are no actual tests, and it takes 20 minutes to rebuild
   doCheck = false;
