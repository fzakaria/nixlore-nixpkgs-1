From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pex: pin hatchlings 1.21.1
Date: Thu, 02 May 2024 13:05:18 +0000
Message-ID: <308522.patch.ebce8cb87b3e@nixpkgs.nixlore.dev>
In-Reply-To: <308522@nixpkgs.nixlore.dev>
References: <308522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308522/commits/ebce8cb87b3e5e5a91859c4ede6889fcf8cf528c
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index daabf4625ce5..242821200d59 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -4,7 +4,18 @@
 , hatchling
 , pythonOlder
 }:
-
+let
+  # Pex requires hatchlings <1.22 atm, but plans to upgrade as per comment in their pyproject.toml
+  # https://github.com/pex-tool/pex/commit/ae6094d66d298eb0a6cd42caadba62fd9a7fe796#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711
+  hatchling_1_21 = hatchling.overridePythonAttrs (old: rec {
+    version = "1.21.1";
+    src = fetchPypi {
+      inherit (old) pname;
+      inherit version;
+      hash = "sha256-u6RARToiTn1EeEV/oujYw2M3Zbr6Apdaa1O5v5F5gLw=";
+    };
+  });
+in
 buildPythonPackage rec {
   pname = "pex";
   version = "2.3.1";
@@ -18,7 +29,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    hatchling
+    hatchling_1_21
   ];
 
   # A few more dependencies I don't want to handle right now...
