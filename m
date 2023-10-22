From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] plug new xorg to toplevel
Date: Sun, 22 Oct 2023 04:56:24 +0000
Message-ID: <262669.patch.269e6546d176@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669/commits/269e6546d176bb436986d4916a5d43a0f4299743
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a23e5416f95..0569351892d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27534,11 +27534,14 @@ with pkgs;
       libdrm = if stdenv.isLinux then libdrm else null;
     };
 
-    generatedPackages = lib.callPackageWith __splicedPackages ../servers/x11/xorg/default.nix { };
+    packages = lib.callPackageWith __splicedPackages ../servers/x11/xorg/call-xorg.nix { };
+    # uncomment allowAliases once treewide replace is done
+    # uncomment lib once the python aliases.nix file format is copied
+    aliases = self: super: /*lib.optionalAttrs config.allowAliases*/ (import ../servers/x11/xorg/xorg-aliases.nix /*lib*/ self super);
 
     xorgPackages = makeScopeWithSplicing' {
       otherSplices = generateSplicesForMkScope "xorg";
-      f = lib.extends overrides generatedPackages;
+      f = lib.extends (lib.composeExtensions aliases overrides) packages;
     };
 
   in recurseIntoAttrs xorgPackages;
