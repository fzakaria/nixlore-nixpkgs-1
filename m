From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.plotly: add `orca` optional dependency set
Date: Thu, 10 Oct 2024 15:52:19 +0000
Message-ID: <347763.patch.20664a4fb51c@nixpkgs.nixlore.dev>
In-Reply-To: <347763@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763/commits/20664a4fb51c4aa6db223ab87c5feee8b652d897
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotly/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index 1d1fe4401ac9..f13f4504ed95 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -20,6 +20,8 @@
   which,
   nbformat,
   scikit-image,
+  orca,
+  psutil,
 }:
 
 buildPythonPackage rec {
@@ -51,6 +53,15 @@ buildPythonPackage rec {
     kaleido
   ];
 
+  # packages/python/plotly/optional-requirements.txt
+  optional-dependencies = {
+    orca = [
+      orca
+      requests
+      psutil
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     pandas
