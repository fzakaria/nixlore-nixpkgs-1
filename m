From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-admin-fe: Hardcode and remove toplevel dependence
Date: Mon, 14 Apr 2025 16:02:22 +0000
Message-ID: <398602.patch.6d8d6c0d475c@nixpkgs.nixlore.dev>
In-Reply-To: <398602@nixpkgs.nixlore.dev>
References: <398602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398602/commits/6d8d6c0d475c7d893f2eae1f10bce2976b61058d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma-admin-fe/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 4 ----
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
index 9bfbd2295f16..3bb2ee12f922 100644
--- a/pkgs/by-name/ak/akkoma-admin-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
@@ -8,7 +8,7 @@
   yarn,
   nodejs,
   git,
-  python3,
+  python311,
   pkg-config,
   libsass,
   nix-update-script,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     yarn
     nodejs
     pkg-config
-    python3
+    python311
     git
     libsass
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d5f56232eac..295b27dcd2c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1051,10 +1051,6 @@ with pkgs;
     );
   };
 
-  akkoma-admin-fe = callPackage ../by-name/ak/akkoma-admin-fe/package.nix {
-    python3 = python311;
-  };
-
   aegisub = callPackage ../by-name/ae/aegisub/package.nix (
     {
       luajit = luajit.override { enable52Compat = true; };
