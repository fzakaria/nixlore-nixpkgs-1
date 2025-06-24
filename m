From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] citrix_workspace: remove versions <= 23.09
Date: Tue, 24 Jun 2025 18:32:33 +0000
Message-ID: <419646.patch.1c25ad4c5d97@nixpkgs.nixlore.dev>
In-Reply-To: <419646@nixpkgs.nixlore.dev>
References: <419646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419646/commits/1c25ad4c5d9750a0e51ecf8b37c122255b59d2b6
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/sources.nix    | 11 +----------
 pkgs/top-level/all-packages.nix                       |  1 -
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index d9de08380bb3..ff7117e9e7ff 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -28,16 +28,6 @@ let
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
 
     "23.11.0" = {
       major = "23";
@@ -114,6 +104,7 @@ let
   unsupportedVersions = [
     "23.02.0"
     "23.07.0"
+    "23.09.0"
   ];
 in
 {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03fb17ebc456..a5fa720ed543 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2548,7 +2548,6 @@ with pkgs;
   circus = with python310Packages; toPythonApplication circus;
 
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
-    citrix_workspace_23_09_0
     citrix_workspace_23_11_0
     citrix_workspace_24_02_0
     citrix_workspace_24_05_0
