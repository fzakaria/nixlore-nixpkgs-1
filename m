From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: use writableTmpDirAsHomeHook
Date: Tue, 15 Apr 2025 20:35:01 +0000
Message-ID: <398978.patch.8f24fe5d7621@nixpkgs.nixlore.dev>
In-Reply-To: <398978@nixpkgs.nixlore.dev>
References: <398978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398978/commits/8f24fe5d7621fab56e3c47210af2ee4dbe11962d
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index 7a739443c37a..ece863e50baf 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -7,6 +7,7 @@
   git,
   spdx-license-list-data,
   replaceVars,
+  writableTmpDirAsHomeHook,
 }:
 
 with python3Packages;
@@ -88,13 +89,13 @@ buildPythonApplication rec {
     ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export PATH=$PATH:$out/bin
   '';
 
   nativeCheckInputs = [
     jsondiff
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   # Install udev rules into a separate output so all of platformio-core is not a dependency if
