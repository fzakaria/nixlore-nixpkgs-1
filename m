From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-terminal: 0.17.7 -> 0.19.1
Date: Fri, 11 Dec 2026 22:37:34 +0000
Message-ID: <601063.patch.6e4e4c717e1f@nixpkgs.nixlore.dev>
In-Reply-To: <601063@nixpkgs.nixlore.dev>
References: <601063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601063/commits/6e4e4c717e1f8f74076fe796829e62af22662ddb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211223734.0jvOo2Bdi6VCiTy9xqa97K-XejvUejVsF-8rOxhVIVo@z>

---
 pkgs/by-name/op/open-terminal/package.nix | 26 ++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix
index d108f27d9910..d1ec3c3cea2e 100644
--- a/pkgs/by-name/op/open-terminal/package.nix
+++ b/pkgs/by-name/op/open-terminal/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "open-terminal";
-  version = "0.17.7";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-terminal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qi0Gme+8267nHRfXvvwQIDmtX8vIBXfN2vivud/PngU=";
+    hash = "sha256-QL9dK6ArTfYBVbS66FfrHtyCeaNqFQoHw23fbG4RA/g=";
   };
 
   build-system = with python3Packages; [ hatchling ];
@@ -24,20 +24,36 @@ python3Packages.buildPythonApplication (finalAttrs: {
     [
       aiofiles
       click
+      dbus-next
       fastapi
       httpx
-      ipykernel
-      nbclient
+      mss
       openpyxl
+      pillow
+      psutil
+      pyautogui
+      pyperclip
       pypdf
       python-docx
       python-multipart
       python-pptx
       striprtf
       uvicorn
+      watchfiles
+      websockets
       xlrd
     ]
-    ++ uvicorn.optional-dependencies.standard;
+    ++ uvicorn.optional-dependencies.standard
+    ++ finalAttrs.passthru.optional-dependencies.notebooks;
+
+  pythonRelaxDeps = [ "pyautogui" ];
+
+  optional-dependencies = with python3Packages; {
+    notebooks = [
+      ipykernel
+      nbclient
+    ];
+  };
 
   # No python tests nor --version flag
   doCheck = false;
