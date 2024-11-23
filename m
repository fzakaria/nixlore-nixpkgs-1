From: "Linus Vettiger" <lv@vlot.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orcania: fix build by ignoring clang errors
Date: Sat, 23 Nov 2024 14:37:34 +0000
Message-ID: <358458.patch.eede03573968@nixpkgs.nixlore.dev>
In-Reply-To: <358458@nixpkgs.nixlore.dev>
References: <358458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358458/commits/eede03573968f88098813f4e204dc4eec9e6d774
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20db00824f87a75a9ff933d93cec69c890f98835)
---
 pkgs/by-name/or/orcania/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/or/orcania/package.nix b/pkgs/by-name/or/orcania/package.nix
index 14cc99622755..e0e3775531df 100644
--- a/pkgs/by-name/or/orcania/package.nix
+++ b/pkgs/by-name/or/orcania/package.nix
@@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DBUILD_ORCANIA_TESTING=on" ];
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=constant-conversion"
+    ]
+  );
+
   doCheck = true;
 
   meta = with lib; {
