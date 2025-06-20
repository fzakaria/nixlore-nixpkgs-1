From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] certsync: 1.5-unstable-2024-03-08 -> 0.1.6
Date: Fri, 20 Jun 2025 20:04:32 +0000
Message-ID: <418520.patch.18e8dc539ce7@nixpkgs.nixlore.dev>
In-Reply-To: <418520@nixpkgs.nixlore.dev>
References: <418520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418520/commits/18e8dc539ce7f9498750ac80e868546d47204ff6
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zblurx/certsync/releases/tag/0.1.6
---
 pkgs/by-name/ce/certsync/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ce/certsync/package.nix b/pkgs/by-name/ce/certsync/package.nix
index e0913596154b..1b059153ab36 100644
--- a/pkgs/by-name/ce/certsync/package.nix
+++ b/pkgs/by-name/ce/certsync/package.nix
@@ -4,34 +4,33 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication rec {
   pname = "certsync";
-  version = "1.5-unstable-2024-03-08";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zblurx";
     repo = "certsync";
-    rev = "712e34c54a63537efd630561aa55dc9d35962c3f";
-    hash = "sha256-YkxEExeu3sBJ93WJGtU5oe3rDS0Ki88vAeGpE23xRwo=";
+    tag = version;
+    hash = "sha256-UNeO9Ldf6h6ykziKVCdAoBIzL5QedbRLFEwyeWDCtUU=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  pythonRelaxDeps = [ "certipy-ad" ];
+
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     certipy-ad
     tqdm
   ];
 
-  pythonImportsCheck = [
-    "certsync"
-  ];
+  pythonImportsCheck = [ "certsync" ];
 
   meta = with lib; {
     description = "Dump NTDS with golden certificates and UnPAC the hash";
     homepage = "https://github.com/zblurx/certsync";
+    changelog = "https://github.com/zblurx/certsync/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "certsync";
