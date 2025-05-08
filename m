From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] beetsPackages.copyartifacts: Put beets in nativeBuildInputs
Date: Thu, 08 May 2025 07:50:45 +0000
Message-ID: <405156.patch.1475adcd67a3@nixpkgs.nixlore.dev>
In-Reply-To: <405156@nixpkgs.nixlore.dev>
References: <405156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405156/commits/1475adcd67a3b3a06babca6bb047234a88f2bb80
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has no real difference on the results, but it makes a bit more sense to
not remove beets from the setup.py file, and depend on it only via
nativeBuildInputs. This is also consistent with other plugins, see:

https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2083635799
---
 pkgs/tools/audio/beets/plugins/copyartifacts.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
index 46bef54e213e..cdd55aa391d2 100644
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
@@ -19,7 +19,6 @@ python3Packages.buildPythonApplication rec {
   };
 
   postPatch = ''
-    sed -i -e '/install_requires/,/\]/{/beets/d}' setup.py
     sed -i -e '/namespace_packages/d' setup.py
     printf 'from pkgutil import extend_path\n__path__ = extend_path(__path__, __name__)\n' >beetsplug/__init__.py
 
@@ -28,13 +27,15 @@ python3Packages.buildPythonApplication rec {
     sed -i -e 's/util\.py3_path/os.fsdecode/g' tests/_common.py
   '';
 
+  nativeBuildInputs = [
+    beets
+  ];
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [ six ];
 
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
-    beets
     writableTmpDirAsHomeHook
   ];
 
