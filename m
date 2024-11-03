From: "alejandro-angulo" <iam@alejandr0angul0.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.typed-settings: fixed failing build
Date: Sun, 03 Nov 2024 17:51:47 +0000
Message-ID: <353448.patch.3cddf760f06f@nixpkgs.nixlore.dev>
In-Reply-To: <353448@nixpkgs.nixlore.dev>
References: <353448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353448/commits/3cddf760f06f02b04276bcdecdc762196d97dcac
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typed-settings/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typed-settings/default.nix b/pkgs/development/python-modules/typed-settings/default.nix
index 8e0428051c27..7ea26fb78da1 100644
--- a/pkgs/development/python-modules/typed-settings/default.nix
+++ b/pkgs/development/python-modules/typed-settings/default.nix
@@ -6,6 +6,7 @@
   click,
   click-option-group,
   fetchPypi,
+  hatch-vcs,
   hatchling,
   hypothesis,
   jinja2,
@@ -15,7 +16,6 @@
   tomli,
   typing-extensions,
 }:
-
 buildPythonPackage rec {
   pname = "typed-settings";
   version = "24.5.0";
@@ -53,6 +53,8 @@ buildPythonPackage rec {
     pydantic = [ pydantic ];
   };
 
+  nativeBuildInputs = [ hatch-vcs ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
