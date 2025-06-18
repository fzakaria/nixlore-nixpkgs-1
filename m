From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.birch: enable fixVersioneerSourcesHook
Date: Wed, 18 Jun 2025 13:55:27 +0000
Message-ID: <417859.patch.fb340ffeeb67@nixpkgs.nixlore.dev>
In-Reply-To: <417859@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859/commits/fb340ffeeb67c75b6b92bc0ed449f0790e1c1584
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/birch/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/birch/default.nix b/pkgs/development/python-modules/birch/default.nix
index 772ab25109e4..3ef64390d04a 100644
--- a/pkgs/development/python-modules/birch/default.nix
+++ b/pkgs/development/python-modules/birch/default.nix
@@ -8,6 +8,7 @@
   pytestCheckHook,
   pytest-cov-stub,
   pyyaml,
+  fixVersioneerSourcesHook,
 }:
 
 buildPythonPackage rec {
@@ -18,8 +19,9 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "shaypal5";
     repo = "birch";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-KdQZzQJvJ+logpcLQfaqqEEZJ/9VmNTQX/a4v0oBC98=";
+    nativeBuildInputs = [ fixVersioneerSourcesHook ];
   };
 
   patches = [
