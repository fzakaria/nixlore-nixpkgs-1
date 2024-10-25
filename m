From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spicy-parser-generator: fix x86_64-darwin build
Date: Fri, 25 Oct 2024 11:57:06 +0000
Message-ID: <351153.patch.1a5d66c1d879@nixpkgs.nixlore.dev>
In-Reply-To: <351153@nixpkgs.nixlore.dev>
References: <351153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351153/commits/1a5d66c1d8796bf86c2339b327ae5cd1841c9778
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/spicy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/parsing/spicy/default.nix b/pkgs/development/tools/parsing/spicy/default.nix
index 095e679f8ccd..6199fad8e637 100644
--- a/pkgs/development/tools/parsing/spicy/default.nix
+++ b/pkgs/development/tools/parsing/spicy/default.nix
@@ -7,6 +7,7 @@
 , bison
 , flex
 , zlib
+, apple-sdk_11
 }:
 
 stdenv.mkDerivation rec {
@@ -34,6 +35,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     flex
     zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_11
   ];
 
   postPatch = ''
@@ -64,5 +67,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.bsd3;
     maintainers = with maintainers; [ tobim ];
+    platforms = platforms.unix;
   };
 }
