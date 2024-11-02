From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.zipstream-ng: switch to pypa builder
Date: Sat, 02 Nov 2024 13:46:13 +0000
Message-ID: <353125.patch.e7bf5fb758c6@nixpkgs.nixlore.dev>
In-Reply-To: <353125@nixpkgs.nixlore.dev>
References: <353125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353125/commits/e7bf5fb758c684f25c7df871b1c7d90923fcc72e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zipstream-ng/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zipstream-ng/default.nix b/pkgs/development/python-modules/zipstream-ng/default.nix
index 6bd4b0860e19..fbc7038a49de 100644
--- a/pkgs/development/python-modules/zipstream-ng/default.nix
+++ b/pkgs/development/python-modules/zipstream-ng/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "zipstream-ng";
   version = "1.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-mmPxzml+gaVg2IQ/Gql+3ru0hHosbyX4WjLCMxD/MJw=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "zipstream" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
