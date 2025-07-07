From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc1541: 4.1 -> 4.2
Date: Mon, 07 Jul 2025 12:37:15 +0000
Message-ID: <423190.patch.f107d00f91df@nixpkgs.nixlore.dev>
In-Reply-To: <423190@nixpkgs.nixlore.dev>
References: <423190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423190/commits/f107d00f91dfaa7701fa04d6f919cc1f0dcf86e3
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc1541/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cc/cc1541/package.nix b/pkgs/by-name/cc/cc1541/package.nix
index e6bc0e56a7d3..6489822249a3 100644
--- a/pkgs/by-name/cc/cc1541/package.nix
+++ b/pkgs/by-name/cc/cc1541/package.nix
@@ -7,16 +7,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cc1541";
-  version = "4.1";
+  version = "4.2";
 
   src = fetchFromBitbucket {
     owner = "ptv_claus";
     repo = "cc1541";
     rev = finalAttrs.version;
-    hash = "sha256-b8cEGC3WxrjebQjed/VD9SIWkiQpNaE2yW+bQRCtmSs=";
+    hash = "sha256-+9ri3fUmxLHXxq9vNMjeNXfHula3PZpjewHO6z7pIhc=";
   };
 
-  env.ENABLE_MAN = 1;
+  # Manual generation broke in 4.2
+  env.ENABLE_MAN = false;
 
   makeFlags = [ "prefix=$(out)" ];
 
