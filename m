From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python311Packages.ipydatawidgets: migrate to pytestCheckHook
Date: Tue, 06 Aug 2024 22:02:58 +0000
Message-ID: <332842.patch.277b1dbd2ea4@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/277b1dbd2ea4e8de3b59f728fa07c2a48992e02e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ipydatawidgets/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ipydatawidgets/default.nix b/pkgs/development/python-modules/ipydatawidgets/default.nix
index 635e55b53382..cacce82794b8 100644
--- a/pkgs/development/python-modules/ipydatawidgets/default.nix
+++ b/pkgs/development/python-modules/ipydatawidgets/default.nix
@@ -3,8 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   isPy27,
-  pytest,
-  pytest-cov-stub,
+  pytestCheckHook,
   nbval,
   jupyter-packaging,
   ipywidgets,
@@ -37,13 +36,10 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest
-    pytest-cov-stub
+    pytestCheckHook
     nbval
   ];
 
-  checkPhase = "pytest ipydatawidgets/tests";
-
   meta = {
     description = "Widgets to help facilitate reuse of large datasets across different widgets";
     homepage = "https://github.com/vidartf/ipydatawidgets";
