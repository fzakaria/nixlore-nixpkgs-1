From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-validator: 3.4.0 -> 3.5.0
Date: Mon, 17 Feb 2025 09:01:07 +0000
Message-ID: <382783.patch.dc49b918c8fd@nixpkgs.nixlore.dev>
In-Reply-To: <382783@nixpkgs.nixlore.dev>
References: <382783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382783/commits/dc49b918c8fd8d335311e1c9565677bee6ff32ce
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stac-validator/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stac-validator/package.nix b/pkgs/by-name/st/stac-validator/package.nix
index 90d77f4d2e27..9abb9da75c03 100644
--- a/pkgs/by-name/st/stac-validator/package.nix
+++ b/pkgs/by-name/st/stac-validator/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "stac-validator";
-  version = "3.4.0";
+  version = "3.5.0";
   pyproject = true;
   disabled = python3Packages.pythonOlder "3.8";
 
@@ -14,11 +14,15 @@ python3Packages.buildPythonPackage rec {
     owner = "stac-utils";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-e3v8WvVbZcxN91w+YNUmSILZ1nZ9Vy1UbEpCQkTMQpQ=";
+    hash = "sha256-/MConEN+fcY3JKqP/24k0l/m2FHNhIqG7k42ldSPZ1U=";
   };
 
   build-system = [ python3Packages.setuptools ];
 
+  pythonRelaxDeps = [
+    "click"
+  ];
+
   dependencies = with python3Packages; [
     click
     jsonschema
