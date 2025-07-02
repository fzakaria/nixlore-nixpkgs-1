From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.vld: 0.18.0-unstable-2024-08-22 -> 0.19.0
Date: Wed, 02 Jul 2025 14:00:27 +0000
Message-ID: <421801.patch.5a26e97ffe6d@nixpkgs.nixlore.dev>
In-Reply-To: <421801@nixpkgs.nixlore.dev>
References: <421801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421801/commits/5a26e97ffe6d16eba5dc546188f5c4da3c0cf657
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/vld/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/vld/default.nix b/pkgs/development/php-packages/vld/default.nix
index 290350fc48af..63e761426ff8 100644
--- a/pkgs/development/php-packages/vld/default.nix
+++ b/pkgs/development/php-packages/vld/default.nix
@@ -6,14 +6,17 @@
   php,
 }:
 
+let
+  version = "0.19.0";
+in
 buildPecl {
   pname = "vld";
-  version = "0.18.0-unstable-2024-08-22";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "derickr";
     repo = "vld";
-    rev = "dc56f73a25b0230745afb5523871f2e8dd33fccd";
+    tag = version;
     hash = "sha256-pQ1KIdGtV7bN5nROOJHR7C1eFMqVioTNLPAsJzH86NI=";
   };
 
