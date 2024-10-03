From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84.extensions.pcov: fix build
Date: Thu, 03 Oct 2024 14:55:00 +0000
Message-ID: <346182.patch.15559ac221e6@nixpkgs.nixlore.dev>
In-Reply-To: <346182@nixpkgs.nixlore.dev>
References: <346182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346182/commits/15559ac221e6d4aa8cf706e44a41061ff747b29a
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pcov/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
index 1ee88135b3b1..02af71c12e6e 100644
--- a/pkgs/development/php-packages/pcov/default.nix
+++ b/pkgs/development/php-packages/pcov/default.nix
@@ -4,6 +4,7 @@
   php,
   pcre2,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 let
@@ -22,6 +23,14 @@ buildPecl {
 
   buildInputs = [ pcre2 ];
 
+  patches = [
+    # Allow building for PHP 8.4
+    (fetchpatch {
+      url = "https://github.com/krakjoe/pcov/commit/7d764c7c2555e8287351961d72be3ebec4d8743f.patch";
+      sha256 = "sha256-5wIHrrCwUXQpPdUg+3Kwyop5yvOzQQ3qc4pQXU8q2OM=";
+    })
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/krakjoe/pcov/releases/tag/v${version}";
     description = "Self contained php-code-coverage compatible driver for PHP";
