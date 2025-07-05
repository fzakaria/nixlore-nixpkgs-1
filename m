From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barman: specify path to file
Date: Sat, 05 Jul 2025 10:35:40 +0000
Message-ID: <422683.patch.8096d0bf377d@nixpkgs.nixlore.dev>
In-Reply-To: <422683@nixpkgs.nixlore.dev>
References: <422683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422683/commits/8096d0bf377d88037d0b51d10ef2e0116370a96f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: https://github.com/NixOS/nixpkgs/issues/422635
---
 pkgs/by-name/ba/barman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 22a7882acb61..1e2f1e8e06c4 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch2,
+  file,
   python3Packages,
   rsync,
   versionCheckHook,
@@ -30,6 +31,12 @@ python3Packages.buildPythonApplication rec {
     })
   ];
 
+  # https://github.com/EnterpriseDB/barman/blob/release/3.14.1/barman/encryption.py#L214
+  postPatch = ''
+    substituteInPlace barman/encryption.py \
+      --replace-fail '"file"' '"${lib.getExe file}"'
+  '';
+
   build-system = with python3Packages; [
     distutils
     setuptools
