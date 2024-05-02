From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ruffle: refactor
Date: Thu, 02 May 2024 00:22:08 +0000
Message-ID: <308399.patch.3b9ec25c5148@nixpkgs.nixlore.dev>
In-Reply-To: <308399@nixpkgs.nixlore.dev>
References: <308399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308399/commits/3b9ec25c51487d1c94d3528ac4f367fce5847153
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/ruffle/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/ruffle/default.nix b/pkgs/applications/emulators/ruffle/default.nix
index b7d842188860..d6b1766a4856 100644
--- a/pkgs/applications/emulators/ruffle/default.nix
+++ b/pkgs/applications/emulators/ruffle/default.nix
@@ -20,13 +20,16 @@
   libxkbcommon,
 }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "ruffle";
+let
   version = "nightly-2024-03-25";
+in
+rustPlatform.buildRustPackage {
+  pname = "ruffle";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
-    repo = pname;
+    repo = "ruffle";
     rev = version;
     hash = "sha256-3G5xSGdMl4ISQmb2BVGdKz1cXU5Mnl+VkVYpJ6P12og=";
   };
