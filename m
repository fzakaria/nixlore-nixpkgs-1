From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pymc: relax pytensor
Date: Mon, 19 May 2025 23:17:28 +0000
Message-ID: <408894.patch.a135b47ed30b@nixpkgs.nixlore.dev>
In-Reply-To: <408894@nixpkgs.nixlore.dev>
References: <408894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408894/commits/a135b47ed30b8f5fa964b0b60a83ef7e93ac9f28
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index a420212baea0..8f2ea6ee717a 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
     versioneer
   ];
 
+  pythonRelaxDeps = [
+    "pytensor"
+  ];
+
   dependencies = [
     arviz
     cachetools
