From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adidnsdump: 1.3.1-unstable-2023-12-13 -> 1.4.0
Date: Fri, 04 Apr 2025 16:13:30 +0000
Message-ID: <396068.patch.e26ae3fdfe0b@nixpkgs.nixlore.dev>
In-Reply-To: <396068@nixpkgs.nixlore.dev>
References: <396068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396068/commits/e26ae3fdfe0b799cbff82922c63542c024631e64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dirkjanm/adidnsdump/compare/refs/tags/v1.3.1-unstable-2023-12-13...v1.4.0

Changelog: https://github.com/dirkjanm/adidnsdump/releases/tag/v1.4.0
---
 pkgs/by-name/ad/adidnsdump/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ad/adidnsdump/package.nix b/pkgs/by-name/ad/adidnsdump/package.nix
index 97b568ab074a..b935efd8552d 100644
--- a/pkgs/by-name/ad/adidnsdump/package.nix
+++ b/pkgs/by-name/ad/adidnsdump/package.nix
@@ -6,33 +6,29 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "adidnsdump";
-  version = "1.3.1-unstable-2023-12-13";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dirkjanm";
     repo = "adidnsdump";
-    rev = "8bbb4b05b2d1b792f3c77ce0a4a762ab9e08727d";
-    hash = "sha256-dIbnUyV3gdWHHoyzD0ME2fXlMoiQkdrqQ7qQ6Ab6qs0=";
+    tag = "v${version}";
+    hash = "sha256-gKOIZuXYm8ltaajmOZXulPX5dI4fWz4xiZ8W0kPpcRk=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     impacket
     ldap3
   ];
 
-  pythonImportsCheck = [
-    "adidnsdump"
-  ];
+  pythonImportsCheck = [ "adidnsdump" ];
 
   meta = with lib; {
     description = "Active Directory Integrated DNS dumping by any authenticated user";
     homepage = "https://github.com/dirkjanm/adidnsdump";
-    changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/v${version}";
+    changelog = "https://github.com/dirkjanm/adidnsdump/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "adidnsdump";
