From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.twitter-common-log: remove
Date: Sun, 14 Jul 2024 06:54:10 +0000
Message-ID: <327034.patch.811f3347fe21@nixpkgs.nixlore.dev>
In-Reply-To: <327034@nixpkgs.nixlore.dev>
References: <327034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327034/commits/811f3347fe215489fd2423ed75c6935426e72a11
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

twitter-common-log has been removed because it is abandoned and
unmaintained

https://github.com/twitter-archive/commons
---
 .../twitter-common-log/default.nix            | 29 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/twitter-common-log/default.nix

diff --git a/pkgs/development/python-modules/twitter-common-log/default.nix b/pkgs/development/python-modules/twitter-common-log/default.nix
deleted file mode 100644
index bd7a2fec8198..000000000000
--- a/pkgs/development/python-modules/twitter-common-log/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  twitter-common-options,
-  twitter-common-dirutil,
-}:
-
-buildPythonPackage rec {
-  pname = "twitter.common.log";
-  version = "0.3.11";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7160a864eed30044705e05b816077dd193aec0c66f50ef1c077b7f8490e0d06a";
-  };
-
-  propagatedBuildInputs = [
-    twitter-common-options
-    twitter-common-dirutil
-  ];
-
-  meta = with lib; {
-    description = "Twitter's common logging library";
-    homepage = "https://twitter.github.io/commons/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ copumpkin ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1c50987c7456..b102f5f74367 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -567,6 +567,7 @@ mapAliases ({
   twitter-common-confluence = throw "twitter-common-confluence has been removed because it is abandoned and unmaintained"; # added 2024-07-14
   twitter-common-dirutil = throw "twitter-common-dirutil has been removed because it is abandoned and unmaintained"; # added 2024-07-14
   twitter-common-lang = throw "twitter-common-lang has been removed because it is abandoned and unmaintained"; # added 2024-07-14
+  twitter-common-log = throw "twitter-common-log has been removed because it is abandoned and unmaintained"; # added 2024-07-14
   types-cryptography = throw "types-cryptography has been removed because it is obsolete since cryptography version 3.4.4."; # added 2022-05-30
   types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
   ufoLib2 = ufolib2; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f327bdd98db6..798d20ac3298 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15740,8 +15740,6 @@ self: super: with self; {
 
   twitter = callPackage ../development/python-modules/twitter { };
 
-  twitter-common-log = callPackage ../development/python-modules/twitter-common-log { };
-
   twitter-common-options = callPackage ../development/python-modules/twitter-common-options { };
 
   twitterapi = callPackage ../development/python-modules/twitterapi { };
