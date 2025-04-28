From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] citrix-workspace: mark 23.09 EOL
Date: Mon, 28 Apr 2025 20:05:28 +0000
Message-ID: <402609.patch.3d2e50c7a314@nixpkgs.nixlore.dev>
In-Reply-To: <402609@nixpkgs.nixlore.dev>
References: <402609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402609/commits/3d2e50c7a3142d76f79bce7856c177591a86d37d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EOL Date
https://www.citrix.com/support/product-lifecycle/workspace-app.html was
2025-03-28

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../networking/remote/citrix-workspace/sources.nix   | 12 +-----------
 pkgs/top-level/all-packages.nix                      |  1 -
 2 files changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index d9de08380bb3..5125933e08aa 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -28,17 +28,6 @@ let
   # The latest versions can be found at https://www.citrix.com/downloads/workspace-app/linux/
   # x86 is unsupported past 23.11, see https://docs.citrix.com/en-us/citrix-workspace-app-for-linux/deprecation
   supportedVersions = lib.mapAttrs mkVersionInfo {
-    "23.09.0" = {
-      major = "23";
-      minor = "9";
-      patch = "0";
-      x64hash = "7b06339654aa27258d6dfa922828b43256e780b282d07109f452246c7aa27514";
-      x86hash = "95436fb289602cf31c65b7df89da145fc170233cb2e758a2f11116f15b57d382";
-      x64suffix = "24";
-      x86suffix = "24";
-      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest9.html";
-    };
-
     "23.11.0" = {
       major = "23";
       minor = "11";
@@ -114,6 +103,7 @@ let
   unsupportedVersions = [
     "23.02.0"
     "23.07.0"
+    "23.09.0"
   ];
 in
 {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 340860d37454..6b52ce48da96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2550,7 +2550,6 @@ with pkgs;
   circus = with python310Packages; toPythonApplication circus;
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
-    citrix_workspace_23_09_0
     citrix_workspace_23_11_0
     citrix_workspace_24_02_0
     citrix_workspace_24_05_0
