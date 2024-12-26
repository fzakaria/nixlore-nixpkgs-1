From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restinio: fix cross compilation
Date: Thu, 26 Dec 2024 11:23:04 +0000
Message-ID: <368300.patch.91ab20c866fb@nixpkgs.nixlore.dev>
In-Reply-To: <368300@nixpkgs.nixlore.dev>
References: <368300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368300/commits/91ab20c866fb86bc8f6012a12d54f152c31ad04a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We always build tests, even when cross compiling. Moving `catch_2_3`
from `checkInputs` to `buildInputs` fixes that mode.
---
 pkgs/by-name/re/restinio/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 3f4a00491f13..0d267b42cc1f 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -54,12 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
         ]
     );
 
-  checkInputs = [
+  buildInputs = [
     catch2_3
   ];
 
   cmakeDir = "../dev";
   cmakeFlags = [
+    "-DCMAKE_CATCH_DISCOVER_TESTS_DISCOVERY_MODE=PRE_TEST"
     "-DRESTINIO_TEST=ON"
     "-DRESTINIO_SAMPLE=OFF"
     "-DRESTINIO_BENCHMARK=OFF"
