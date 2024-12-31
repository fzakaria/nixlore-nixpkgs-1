From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.qmk-dotty-dict: remove
Date: Tue, 31 Dec 2024 17:13:34 +0000
Message-ID: <369725.patch.1f5a0cdf8b77@nixpkgs.nixlore.dev>
In-Reply-To: <369725@nixpkgs.nixlore.dev>
References: <369725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369725/commits/1f5a0cdf8b77904e39d20173c6ac4aafa4b35f71
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qmk-dotty-dict has been removed. It is no longer needed since the fixes
have been merged into dotty-dict.
---
 .../python-modules/qmk-dotty-dict/default.nix | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qmk-dotty-dict/default.nix

diff --git a/pkgs/development/python-modules/qmk-dotty-dict/default.nix b/pkgs/development/python-modules/qmk-dotty-dict/default.nix
deleted file mode 100644
index b5399d896844..000000000000
--- a/pkgs/development/python-modules/qmk-dotty-dict/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-  poetry-core,
-}:
-
-buildPythonPackage rec {
-  pname = "qmk_dotty_dict";
-  version = "1.3.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pawelzny";
-    repo = "dotty_dict";
-    tag = "v${version}";
-    hash = "sha256-kY7o9wgfsV7oc5twOeuhG47C0Js6JzCt02S9Sd8dSGc=";
-  };
-
-  nativeBuildInputs = [ poetry-core ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/pawelzny/dotty_dict";
-    description = "Dictionary wrapper for quick access to deeply nested keys";
-    longDescription = ''
-      This is a version of dotty-dict by QMK (https://qmk.fm) since the original
-      dotty-dict published to pypi has non-ASCII characters that breaks with
-      some non-UTF8 locale settings.
-    '';
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d6fc096ca3c2..ab45e88b25ec 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -582,6 +582,7 @@ mapAliases ({
   qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
   qds-sdk = throw "qds-sdk was removed as it is unmaintained upstream and depends on the removed boto package"; # Added 2024-09-22
   qds_sdk = qds-sdk; # added 2023-10-21
+  qmk-dotty-dict = throw "qmk-dotty-dict has been removed. It is no longer needed since the fixes have been merged into dotty-dict."; # added 2025-01-01
   Quandl = quandl; # added 2023-02-19
   quamash = throw "'quamash' has been removed, since it is unmaintained and broken"; # added 2024-10-17
   querystring_parser = querystring-parser; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb340ba7b420..8277eee0a863 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13769,8 +13769,6 @@ self: super: with self; {
 
   qutip = callPackage ../development/python-modules/qutip { };
 
-  qmk-dotty-dict = callPackage ../development/python-modules/qmk-dotty-dict { };
-
   pythonqwt = callPackage ../development/python-modules/pythonqwt { };
 
   r2pipe = callPackage ../development/python-modules/r2pipe { };
