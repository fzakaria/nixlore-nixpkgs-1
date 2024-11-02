From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libspf2: fix darwin build
Date: Sat, 02 Nov 2024 18:06:39 +0000
Message-ID: <353188.patch.fb76fc7ad538@nixpkgs.nixlore.dev>
In-Reply-To: <353188@nixpkgs.nixlore.dev>
References: <353188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353188/commits/fb76fc7ad538135eccad24fd0ea95a778f8f29a0
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libspf2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libspf2/default.nix b/pkgs/development/libraries/libspf2/default.nix
index d8746f72f3b5..9e64441af558 100644
--- a/pkgs/development/libraries/libspf2/default.nix
+++ b/pkgs/development/libraries/libspf2/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
       -e '/bin_PROGRAMS/s/spf_example_static//' src/spf_example/Makefile.am
   '';
 
+  CFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-implicit-function-declaration";
+
   doCheck = true;
 
   meta = with lib; {
