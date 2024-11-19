From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scikit-image: fix tests with overridePythonAttrs
Date: Tue, 19 Nov 2024 08:46:05 +0000
Message-ID: <357196.patch.ba7101ffe856@nixpkgs.nixlore.dev>
In-Reply-To: <357196@nixpkgs.nixlore.dev>
References: <357196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357196/commits/ba7101ffe856f58b79d1bc2c45f68d28e2f51b68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage no longer provide local .override attribute. Use
overridePythonAttrs instead.

(cherry picked from commit 38e77220352ec445632cc862fd8987cbefa75225)
---
 pkgs/development/python-modules/scikit-image/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index b04e02faa6e3..93738259f2f8 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -157,7 +157,7 @@ let
     ];
 
     passthru.tests = {
-      all-tests = self.override { doCheck = true; };
+      all-tests = self.overridePythonAttrs { doCheck = true; };
     };
 
     meta = {
