From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libqxp: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:30 +0000
Message-ID: <601308.patch.dc8fc5724a5c@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/dc8fc5724a5c3025b2078be733e9aef875c2dfa8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqxp/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libqxp/package.nix b/pkgs/by-name/li/libqxp/package.nix
index dc6c5a49c43e..4f96563853de 100644
--- a/pkgs/by-name/li/libqxp/package.nix
+++ b/pkgs/by-name/li/libqxp/package.nix
@@ -18,12 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cdf9URJUXANhTIbpmeBycaicmNb6YS4sOZc2u1lshUc=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    doxygen
+  ];
 
   buildInputs = [
     boost
     cppunit
-    doxygen
     icu
     librevenge
   ];
