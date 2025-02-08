From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] h2o: remove rec in favor of finalAttrs
Date: Sat, 08 Feb 2025 09:38:32 +0000
Message-ID: <380301.patch.618ad680d8da@nixpkgs.nixlore.dev>
In-Reply-To: <380301@nixpkgs.nixlore.dev>
References: <380301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380301/commits/618ad680d8da56b12be4f684e79330c89be972a3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 3fafadb333f8..77575c525afe 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -10,14 +10,14 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
   version = "2.3.0-beta2";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "0lwg5sfsr7fw7cfy0hrhadgixm35b5cgcvlhwhbk89j72y1bqi6n";
   };
 
@@ -46,4 +46,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ thoughtpolice ];
     platforms = platforms.linux;
   };
-}
+})
