From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gnatPackages.gnatcoll-cpp: init at 25.0.0
Date: Fri, 01 Nov 2024 12:26:07 +0000
Message-ID: <352856.patch.b2020771fc71@nixpkgs.nixlore.dev>
In-Reply-To: <352856@nixpkgs.nixlore.dev>
References: <352856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352856/commits/b2020771fc7184cca03ac17d5e48f0dcac7325ce
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnatcoll_cpp adds bindings to C++ strings:
https://github.com/AdaCore/gnatcoll-bindings/commit/f24b27680af56214f35c5ad69229f3d44e100394
---
 pkgs/development/ada-modules/gnatcoll/bindings.nix | 1 +
 pkgs/top-level/ada-packages.nix                    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index 8a23f1447d7f..b5ca0bead755 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -27,6 +27,7 @@ let
     python3 = [ python3 ncurses ];
     syslog = [ ];
     zlib = [ zlib ];
+    cpp = [ ];
   };
 in
 
diff --git a/pkgs/top-level/ada-packages.nix b/pkgs/top-level/ada-packages.nix
index 267aba9bc55b..d2f86c0c1301 100644
--- a/pkgs/top-level/ada-packages.nix
+++ b/pkgs/top-level/ada-packages.nix
@@ -26,6 +26,7 @@ makeScopeWithSplicing' {
     gnatcoll-core     = self.callPackage ../development/ada-modules/gnatcoll/core.nix { };
 
     # gnatcoll-bindings repository
+    gnatcoll-cpp      = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "cpp"; };
     gnatcoll-gmp      = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "gmp"; };
     gnatcoll-iconv    = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "iconv"; };
     gnatcoll-lzma     = self.callPackage ../development/ada-modules/gnatcoll/bindings.nix { component = "lzma"; };
