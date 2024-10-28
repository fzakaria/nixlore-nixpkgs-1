From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.versioningit: don't test with pydantic_1
Date: Mon, 28 Oct 2024 02:03:14 +0000
Message-ID: <351793.patch.5abf5d4a9baa@nixpkgs.nixlore.dev>
In-Reply-To: <351793@nixpkgs.nixlore.dev>
References: <351793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351793/commits/5abf5d4a9baa06e10272297562139d818d431a17
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/versioningit/default.nix | 3 +++
 pkgs/servers/home-assistant/default.nix                  | 4 ----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 9abbf8bba33b..2dfe93144469 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -36,6 +36,9 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ]
     ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
+  # AttributeError: type object 'CaseDetails' has no attribute 'model_validate_json'
+  doCheck = lib.versionAtLeast pydantic.version "2";
+
   nativeCheckInputs = [
     pytestCheckHook
     build
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c39617fc84ca..532a5ce32d32 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -318,10 +318,6 @@ let
         ];
       };
 
-      versioningit = super.versioningit.overridePythonAttrs {
-        doCheck = false;
-      };
-
       # Pinned due to API changes ~1.0
       vultr = super.vultr.overridePythonAttrs (oldAttrs: rec {
         version = "0.1.2";
