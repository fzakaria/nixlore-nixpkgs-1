From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zulip-emoji-mapping: remove python3Packages usage
Date: Sat, 21 Sep 2024 02:36:10 +0000
Message-ID: <343407.patch.6b4efdfe2c1f@nixpkgs.nixlore.dev>
In-Reply-To: <343407@nixpkgs.nixlore.dev>
References: <343407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343407/commits/6b4efdfe2c1f0636fcf4298ff279d0930ca127ab
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zulip-emoji-mapping/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
index 74c6919b2e9b..d27d2fd355b0 100644
--- a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
+  buildPythonPackage,
   fetchFromGitHub,
-  python3Packages,
+  setuptools,
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "zulip-emoji-mapping";
   version = "1.0.1";
   pyproject = true;
@@ -16,7 +17,7 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
   };
 
-  build-system = with python3Packages; [
+  build-system = [
     setuptools
   ];
 
