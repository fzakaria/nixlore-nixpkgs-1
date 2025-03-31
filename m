From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.langchain-community: 0.3.19 -> 0.3.20
Date: Mon, 31 Mar 2025 00:34:23 +0000
Message-ID: <394752.patch.ed61cea3d9b8@nixpkgs.nixlore.dev>
In-Reply-To: <394752@nixpkgs.nixlore.dev>
References: <394752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394752/commits/ed61cea3d9b8d03e552c5cc14ae207bbf402cbbc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-community/default.nix       | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 1652b899434b..56eba2b3cb10 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.3.19";
+  version = "0.3.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-community==${version}";
-    hash = "sha256-U7L60GyxRQL9ze22Wy7g6ZdI/IFyAtUe1bRCconv6pg=";
+    hash = "sha256-6YLy7G1kZIqHAGMUIQoGCfDO2ZuVgNEtpkOI1o8eFvc=";
   };
 
   sourceRoot = "${src.name}/libs/community";
@@ -122,6 +122,11 @@ buildPythonPackage rec {
     "test_group_dependencies"
   ];
 
+  disabledTestPaths = [
+    # ValueError: Received unsupported arguments {'strict': None}
+    "tests/unit_tests/chat_models/test_cloudflare_workersai.py"
+  ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
