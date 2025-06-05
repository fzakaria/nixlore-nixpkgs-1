From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xva-img: 1.4.2 -> 1.5
Date: Thu, 05 Jun 2025 17:30:01 +0000
Message-ID: <414288.patch.9750d13712f7@nixpkgs.nixlore.dev>
In-Reply-To: <414288@nixpkgs.nixlore.dev>
References: <414288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414288/commits/9750d13712f7001cecd64eab39a114c12eb42282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eriklax/xva-img/compare/1.4.2...1.5
---
 pkgs/by-name/xv/xva-img/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xv/xva-img/package.nix b/pkgs/by-name/xv/xva-img/package.nix
index 64b3c36e9212..13cf40683e32 100644
--- a/pkgs/by-name/xv/xva-img/package.nix
+++ b/pkgs/by-name/xv/xva-img/package.nix
@@ -1,25 +1,29 @@
 {
-  stdenv,
   lib,
+  stdenv,
   cmake,
   fetchFromGitHub,
   openssl,
+  xxHash,
 }:
 
 stdenv.mkDerivation rec {
   pname = "xva-img";
-  version = "1.4.2";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "eriklax";
     repo = "xva-img";
-    rev = version;
-    sha256 = "sha256-QHCKGsHSMT2P64No1IUCjenm1XZMSgEvsJGJOyHFZS8=";
+    tag = version;
+    hash = "sha256-YyWfN6VcEABmzHkkoA/kRehLum1UxsNJ58XBs1pl+c8=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    xxHash
+  ];
 
   meta = {
     maintainers = with lib.maintainers; [ willibutz ];
