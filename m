From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kdePackages.qqc2-desktop-style: add new qttools dependency
Date: Fri, 12 Apr 2024 16:33:12 +0000
Message-ID: <303657.patch.0aed6cb2b36c@nixpkgs.nixlore.dev>
In-Reply-To: <303657@nixpkgs.nixlore.dev>
References: <303657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303657/commits/0aed6cb2b36cafbe66ba5ae970e45258e4a59db4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/qqc2-desktop-style/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
index 13d7c9c92153..d681efd14f41 100644
--- a/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
+++ b/pkgs/kde/frameworks/qqc2-desktop-style/default.nix
@@ -1,11 +1,13 @@
 {
   mkKdeDerivation,
   qtdeclarative,
+  qttools,
   sonnet,
 }:
 mkKdeDerivation {
   pname = "qqc2-desktop-style";
 
+  extraNativeBuildInputs = [qttools];
   extraBuildInputs = [qtdeclarative];
   extraPropagatedBuildInputs = [sonnet];
 }
