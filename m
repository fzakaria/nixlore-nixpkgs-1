From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] local-ai: buildGoModules do not allow to use buildFlags
Date: Fri, 22 Mar 2024 16:59:41 +0000
Message-ID: <298112.patch.5cd992bea02f@nixpkgs.nixlore.dev>
In-Reply-To: <298112@nixpkgs.nixlore.dev>
References: <298112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298112/commits/5cd992bea02feb4de02bd84f6fd472fa854cc071
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/local-ai/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
index 328712ba3d04..99b66148e5ad 100644
--- a/pkgs/by-name/lo/local-ai/package.nix
+++ b/pkgs/by-name/lo/local-ai/package.nix
@@ -368,10 +368,11 @@ let
 
     proxyVendor = true;
 
-    # should be passed as buildFlags, but build system failes with spaces
+    # should be passed as makeFlags, but build system failes with strings
+    # containing spaces
     env.GO_TAGS = builtins.concatStringsSep " " GO_TAGS;
 
-    buildFlags = [
+    makeFlags = [
       "VERSION=v${version}"
       "BUILD_TYPE=${BUILD_TYPE}"
     ]
