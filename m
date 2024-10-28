From: "Pablo Fraile Alonso" <pablo@pablofraile.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.insightface: disable passhtru tests for aarch64
Date: Mon, 28 Oct 2024 15:36:04 +0000
Message-ID: <351917.patch.f20c1e48dcb4@nixpkgs.nixlore.dev>
In-Reply-To: <351917@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917/commits/f20c1e48dcb4b6b26b229fa2454623c5b5eb9c13
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/insightface/default.nix     | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index b8e3127c3896..686717fd7884 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -65,13 +65,17 @@ buildPythonPackage rec {
     "insightface.app"
     "insightface.data"
   ];
-  passthru.tests.version = testers.testVersion {
-    package = insightface;
-    command = "insightface-cli --help";
-    # Doesn't support --version but we still want to make sure the cli is executable
-    # and returns the help output
-    version = "help";
-  };
+  passthru.tests.version =
+    if (stdenv.buildPlatform.system != "aarch64-linux") then
+      testers.testVersion {
+        package = insightface;
+        command = "insightface-cli --help";
+        # Doesn't support --version but we still want to make sure the cli is executable
+        # and returns the help output
+        version = "help";
+      }
+    else
+      null;
 
   doCheck = false; # Upstream has no tests
 
