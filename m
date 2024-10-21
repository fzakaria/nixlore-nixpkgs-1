From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.scikit-image: fix tests with overridePythonAttrs
Date: Mon, 21 Oct 2024 02:46:28 +0000
Message-ID: <350127.patch.38e77220352e@nixpkgs.nixlore.dev>
In-Reply-To: <350127@nixpkgs.nixlore.dev>
References: <350127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350127/commits/38e77220352ec445632cc862fd8987cbefa75225
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage no longer provide local .override attribute. Use
overridePythonAttrs instead.
---
 pkgs/development/python-modules/scikit-image/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index 6eb9bc428949..de99c71a72af 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -157,7 +157,7 @@ let
     ];
 
     passthru.tests = {
-      all-tests = self.override { doCheck = true; };
+      all-tests = self.overridePythonAttrs { doCheck = true; };
     };
 
     meta = {
