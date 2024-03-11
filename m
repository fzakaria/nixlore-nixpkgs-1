From: "Blaz Prah" <blaz@echo.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix upsnap
Date: Mon, 11 Mar 2024 17:46:31 +0000
Message-ID: <295071.patch.5b18b067232b@nixpkgs.nixlore.dev>
In-Reply-To: <295071@nixpkgs.nixlore.dev>
References: <295071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295071/commits/5b18b067232b7fcf6443e85c98d3c4e680fdd7e3
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsnap/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/up/upsnap/package.nix b/pkgs/by-name/up/upsnap/package.nix
index 9be78e79ced4..35bd12edcfc5 100644
--- a/pkgs/by-name/up/upsnap/package.nix
+++ b/pkgs/by-name/up/upsnap/package.nix
@@ -18,13 +18,15 @@ in
     pname = "upsnap";
     version = version;
 
-    src = builtins.path {path = "${src}/backend";};
-
-    outputs = ["out"];
+    inherit src;
+    sourceRoot = "${src.name}/backend";
 
     preBuild = let
       frontend = mkPnpmPackage {
-        src = builtins.path {path = "${src}/frontend";};
+        inherit src;
+        sourceRoot = "${src.name}/frontend";
+        packageJSON = "${src}/frontend/package.json";
+        pnpmLockYaml = "${src}/frontend/pnpm-lock.yaml";
         distDir = ".";
       };
     in ''
