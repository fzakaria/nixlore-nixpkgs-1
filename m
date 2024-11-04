From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ush: switch to pypa builder
Date: Mon, 04 Nov 2024 13:53:53 +0000
Message-ID: <353647.patch.9f2b4ca03cee@nixpkgs.nixlore.dev>
In-Reply-To: <353647@nixpkgs.nixlore.dev>
References: <353647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353647/commits/9f2b4ca03cee23bc46719c9c87e7382a102ccf6d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ush/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ush/default.nix b/pkgs/development/python-modules/ush/default.nix
index ac11157cfaa1..714bb5a630b0 100644
--- a/pkgs/development/python-modules/ush/default.nix
+++ b/pkgs/development/python-modules/ush/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   pytestCheckHook,
   six,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ush";
   version = "4.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tarruda";
@@ -18,6 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-a6ICbd8647DRtuHl2vs64bsChUjlpuWHV1ipBdFA600=";
   };
 
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ush" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     six
