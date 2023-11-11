From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.tableauserverclient: add pythonImportsCheck
Date: Sat, 11 Nov 2023 22:34:26 +0000
Message-ID: <266923.patch.2eb5878bf05a@nixpkgs.nixlore.dev>
In-Reply-To: <266923@nixpkgs.nixlore.dev>
References: <266923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266923/commits/2eb5878bf05a8f898b1a062be74d6bf4b7151f99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tableauserverclient/default.nix            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tableauserverclient/default.nix b/pkgs/development/python-modules/tableauserverclient/default.nix
index f87c975f5a2c..6bcdde6c7390 100644
--- a/pkgs/development/python-modules/tableauserverclient/default.nix
+++ b/pkgs/development/python-modules/tableauserverclient/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
   # Tests attempt to create some file artifacts and fails
   doCheck = false;
 
+  pythonImportsCheck = [
+    "tableauserverclient"
+  ];
+
   meta = with lib; {
     description = "Module for working with the Tableau Server REST API";
     homepage = "https://github.com/tableau/server-client-python";
