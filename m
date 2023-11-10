From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python311Packages.omemo-dr: enable tests
Date: Fri, 10 Nov 2023 07:45:00 +0000
Message-ID: <266615.patch.06d26d1be0af@nixpkgs.nixlore.dev>
In-Reply-To: <266615@nixpkgs.nixlore.dev>
References: <266615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266615/commits/06d26d1be0af35928bf32c89786321179c380484
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omemo-dr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
index f2dcf73ddb37..03850fc8cca7 100644
--- a/pkgs/development/python-modules/omemo-dr/default.nix
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -3,6 +3,7 @@
 , cryptography
 , fetchPypi
 , protobuf
+, pytestCheckHook
 , pythonOlder
 , setuptools
 }:
@@ -28,6 +29,10 @@ buildPythonPackage rec {
     protobuf
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "omemo_dr"
   ];
