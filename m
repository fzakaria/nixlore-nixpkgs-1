From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.moire: init at unstable-2023-08-20
Date: Sat, 20 Apr 2024 18:38:29 +0000
Message-ID: <305602.patch.c853dbf7e871@nixpkgs.nixlore.dev>
In-Reply-To: <305602@nixpkgs.nixlore.dev>
References: <305602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305602/commits/c853dbf7e8711e5c8e523631a6c7ef7b07ab453a
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moire/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/moire/default.nix

diff --git a/pkgs/development/python-modules/moire/default.nix b/pkgs/development/python-modules/moire/default.nix
new file mode 100644
index 000000000000..f791e896e0ba
--- /dev/null
+++ b/pkgs/development/python-modules/moire/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage {
+  pname = "moire";
+  version = "unstable-2023-08-20";
+
+  src = fetchFromGitHub {
+    owner = "enzet";
+    repo = "Moire";
+    rev = "d4c6635ee9b498c5820ce4af31a231c86a8cd094";
+    hash = "sha256-HznIlrY/IBSz6QzEyktwEwYMvNR+psHO4ZLfcgMkl9s=";
+  };
+
+  pythonImportsCheck = [ "moire" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/enzet/Moire";
+    description = "Simple markup language";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eliandoran ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3a465858bf4..dd93e9601c0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7567,6 +7567,8 @@ self: super: with self; {
 
   mohawk = callPackage ../development/python-modules/mohawk { };
 
+  moire = callPackage ../development/python-modules/moire { };
+
   molecule = callPackage ../development/python-modules/molecule { };
 
   molecule-plugins = callPackage ../development/python-modules/molecule/plugins.nix { };
