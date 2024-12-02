From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] malcontent: Add malcontent-ui to passthru.tests
Date: Mon, 02 Dec 2024 20:45:18 +0000
Message-ID: <361210.patch.91e9fa49d222@nixpkgs.nixlore.dev>
In-Reply-To: <361210@nixpkgs.nixlore.dev>
References: <361210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361210/commits/91e9fa49d2227d2440c8e341e84cc1b7002fb46c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/malcontent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
index 76d59f6737cd..faa48dda2739 100644
--- a/pkgs/development/libraries/malcontent/default.nix
+++ b/pkgs/development/libraries/malcontent/default.nix
@@ -14,6 +14,7 @@
 , glib-testing
 , python3
 , nixosTests
+, malcontent-ui
 }:
 
 stdenv.mkDerivation rec {
@@ -86,6 +87,7 @@ stdenv.mkDerivation rec {
   passthru = {
     tests = {
       installedTests = nixosTests.installed-tests.malcontent;
+      inherit malcontent-ui;
     };
   };
 
