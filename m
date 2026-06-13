From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zstd: migrate to pyproject
Date: Sat, 13 Jun 2026 19:20:03 +0000
Message-ID: <531451.patch.da21a18277ec@nixpkgs.nixlore.dev>
In-Reply-To: <531451@nixpkgs.nixlore.dev>
References: <531451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531451/commits/da21a18277ec9a776d54b74f3913cd94114458a5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zstd/default.nix b/pkgs/development/python-modules/zstd/default.nix
index b2ad8de91863..b88d845155ba 100644
--- a/pkgs/development/python-modules/zstd/default.nix
+++ b/pkgs/development/python-modules/zstd/default.nix
@@ -3,6 +3,7 @@
   pkg-config,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   buildPackages,
   zstd,
   pytest,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "zstd";
   version = "1.5.7.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -23,6 +24,8 @@ buildPythonPackage rec {
       --replace "/usr/bin/pkg-config" "${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
   '';
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zstd ];
 
