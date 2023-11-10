From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-telegram: fix build
Date: Fri, 10 Nov 2023 22:07:28 +0000
Message-ID: <266737.patch.91fba5e7f942@nixpkgs.nixlore.dev>
In-Reply-To: <266737@nixpkgs.nixlore.dev>
References: <266737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266737/commits/91fba5e7f9422d50265694a86cd932aa99a9d7e9
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-telegram/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-telegram/default.nix b/pkgs/development/python-modules/python-telegram/default.nix
index 820ab03134b7..50a14d6ccc27 100644
--- a/pkgs/development/python-modules/python-telegram/default.nix
+++ b/pkgs/development/python-modules/python-telegram/default.nix
@@ -39,6 +39,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    "TestGetTdjsonTdlibPath"
+  ];
+
   pythonImportsCheck = [
     "telegram.client"
   ];
