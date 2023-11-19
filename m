From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugrep: 4.3.2 -> 4.3.3
Date: Sun, 19 Nov 2023 02:51:43 +0000
Message-ID: <268430.patch.dea7acfd66df@nixpkgs.nixlore.dev>
In-Reply-To: <268430@nixpkgs.nixlore.dev>
References: <268430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268430/commits/dea7acfd66df1288e1f629ecffb485ec96ea7507
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable bzip3 support
---
 pkgs/tools/text/ugrep/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
index c347ac967cc8..f38301873be3 100644
--- a/pkgs/tools/text/ugrep/default.nix
+++ b/pkgs/tools/text/ugrep/default.nix
@@ -8,17 +8,18 @@
 , xz
 , zlib
 , zstd
+, bzip3
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ugrep";
-  version = "4.3.2";
+  version = "4.3.3";
 
   src = fetchFromGitHub {
     owner = "Genivia";
     repo = "ugrep";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0yg68lBEHiyRD3FE5oe67hMhhEHOFf7/PMA+88J9LuI=";
+    hash = "sha256-GYqIunSApnBfct+olre0eGy8KuOtbaiPvW0tQIcBRLQ=";
   };
 
   buildInputs = [
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     zlib
     zstd
+    bzip3
   ];
 
   meta = with lib; {
