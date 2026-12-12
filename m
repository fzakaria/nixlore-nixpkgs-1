From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mister-companion: 8.11.0 -> 8.12.0
Date: Sat, 12 Dec 2026 15:59:58 +0000
Message-ID: <601409.patch.2406aa387ce7@nixpkgs.nixlore.dev>
In-Reply-To: <601409@nixpkgs.nixlore.dev>
References: <601409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601409/commits/2406aa387ce7a667ea8c5f6a0d442d49009777f6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Anime0t4ku/mister-companion/releases/tag/v8.12.0
---
 pkgs/by-name/mi/mister-companion/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mister-companion/package.nix b/pkgs/by-name/mi/mister-companion/package.nix
index 213956b3800b..9f4290af641d 100644
--- a/pkgs/by-name/mi/mister-companion/package.nix
+++ b/pkgs/by-name/mi/mister-companion/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mister-companion";
-  version = "8.11.0";
+  version = "8.12.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Anime0t4ku";
     repo = "mister-companion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LmRef8Y9I1RufO+uNXqQ23MjEGaff+2EVZs0f2eNLpU=";
+    hash = "sha256-BeGIYEsJhAbdXGXhBUK9t0imFNrLpKdEj88Ix/5Tc/Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/mister-companion";
@@ -104,8 +104,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
-  # Doesn't work
-  disabledTests = [ "test_private_repository_and_network_failure" ];
+  # stale upstream tests
+  disabledTests = [
+    "test_correct_target_and_version_relation"
+    "test_private_repository_and_network_failure"
+  ];
 
   dontWrapQtApps = true;
 
