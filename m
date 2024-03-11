From: "Blaz Prah" <blaz@echo.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fix upsnap
Date: Mon, 11 Mar 2024 17:46:30 +0000
Message-ID: <295071.patch.c33e7d1c120b@nixpkgs.nixlore.dev>
In-Reply-To: <295071@nixpkgs.nixlore.dev>
References: <295071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295071/commits/c33e7d1c120b0827a00f8035c404f38e607a68b5
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsnap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/up/upsnap/package.nix b/pkgs/by-name/up/upsnap/package.nix
index fdd627959c9b..9be78e79ced4 100644
--- a/pkgs/by-name/up/upsnap/package.nix
+++ b/pkgs/by-name/up/upsnap/package.nix
@@ -20,6 +20,8 @@ in
 
     src = builtins.path {path = "${src}/backend";};
 
+    outputs = ["out"];
+
     preBuild = let
       frontend = mkPnpmPackage {
         src = builtins.path {path = "${src}/frontend";};
