From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.paddlex: fix
Date: Wed, 11 Jun 2025 05:37:45 +0000
Message-ID: <415761.patch.e47dd7adf951@nixpkgs.nixlore.dev>
In-Reply-To: <415761@nixpkgs.nixlore.dev>
References: <415761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415761/commits/e47dd7adf951de4c65f4696f207e2e45c101dae9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlex/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index 68f196c3dcf1..a60c3e1d8534 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -17,6 +17,7 @@
   ruamel-yaml,
   typing-extensions,
   ujson,
+  distutils,
 }:
 
 let
@@ -34,6 +35,10 @@ let
 
     build-system = [ setuptools ];
 
+    dependencies = [ distutils ];
+
+    pythonImportsCheck = [ "GPUtil" ];
+
     meta = {
       homepage = "https://github.com/anderskm/gputil";
       license = lib.licenses.mit;
