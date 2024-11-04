From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vix: limit package to x86_64-linux
Date: Mon, 04 Nov 2024 03:31:47 +0000
Message-ID: <353569.patch.5b265a9a88b1@nixpkgs.nixlore.dev>
In-Reply-To: <353569@nixpkgs.nixlore.dev>
References: <353569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353569/commits/5b265a9a88b193125d21eb5214f643e1dd3285d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And disable sdltest on darwin, if this limitation is ever fixed, since
running sdltest breaks during configure.
---
 pkgs/tools/misc/vix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/vix/default.nix b/pkgs/tools/misc/vix/default.nix
index 262958c9c2fd..3da61236e067 100644
--- a/pkgs/tools/misc/vix/default.nix
+++ b/pkgs/tools/misc/vix/default.nix
@@ -13,6 +13,10 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  configureFlags = [
+    (lib.enableFeature (!stdenv.isDarwin) "sdltest")
+  ];
+
   buildInputs = [ SDL ];
 
   meta = with lib; {
@@ -21,5 +25,7 @@ stdenv.mkDerivation {
     license = licenses.gpl3;
     maintainers = [ maintainers.ehmry ];
     mainProgram = "vix";
+    # sys/io.h missing on other platforms
+    platforms = [ "x86_64-linux" ];
   };
 }
