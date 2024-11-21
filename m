From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pantheon.switchboard-plug-about: Backport fwupd 2.0.0 support
Date: Thu, 21 Nov 2024 12:21:21 +0000
Message-ID: <357882.patch.35d963f9c5c7@nixpkgs.nixlore.dev>
In-Reply-To: <357882@nixpkgs.nixlore.dev>
References: <357882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357882/commits/35d963f9c5c769a63510072cbeff6725925410e7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See fwupd@fbcffc7 ("Use typdef enums in more places to ensure type safety").
---
 .../pantheon/apps/switchboard-plugs/about/default.nix  | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
index 51fbfb7cc370..d4683e87899b 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , nix-update-script
 , meson
 , ninja
@@ -32,6 +33,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6b6nuOp4pEufHEmTraSfKpbtPuO3Z9hQJfvKuuyy7as=";
   };
 
+  patches = [
+    # Fix build with fwupd 2.0.0
+    # https://github.com/elementary/switchboard-plug-about/pull/343
+    (fetchpatch {
+      url = "https://github.com/elementary/switchboard-plug-about/commit/6f8ba61cb3d82229e19358ede81b77f66dbb06a2.patch";
+      hash = "sha256-E9itq/KGzw36S1dAFoCowa/A2/f6Shx9F379nEIM2qI=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
