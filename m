From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] nixos/mealie: init tests
Date: Fri, 15 Mar 2024 21:11:44 +0000
Message-ID: <296257.patch.30c38e413f58@nixpkgs.nixlore.dev>
In-Reply-To: <296257@nixpkgs.nixlore.dev>
References: <296257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296257/commits/30c38e413f585a869a171653e666d5badf03c2d5
X-GitHub-Login: becknik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
(cherry picked from commit aeb79caaf67e8aa73ac7b4b0a477f38b4d0cab09)
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/mealie.nix             | 24 ++++++++++++++++++++++++
 pkgs/by-name/me/mealie/package.nix |  5 +++++
 3 files changed, 30 insertions(+)
 create mode 100644 nixos/tests/mealie.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ba20943bc7d5..cdde035e071a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -500,6 +500,7 @@ in {
   matrix-synapse = handleTest ./matrix/synapse.nix {};
   matrix-synapse-workers = handleTest ./matrix/synapse-workers.nix {};
   mattermost = handleTest ./mattermost.nix {};
+  mealie = handleTest ./mealie.nix {};
   mediamtx = handleTest ./mediamtx.nix {};
   mediatomb = handleTest ./mediatomb.nix {};
   mediawiki = handleTest ./mediawiki.nix {};
diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
new file mode 100644
index 000000000000..88f749c71294
--- /dev/null
+++ b/nixos/tests/mealie.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+
+{
+  name = "mealie";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ litchipi ];
+  };
+
+  nodes = {
+    server = {
+      services.mealie = {
+        enable = true;
+        port = 9001;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    server.wait_for_unit("mealie.service")
+    server.wait_for_open_port(9001)
+    server.succeed("curl --fail http://localhost:9001")
+  '';
+})
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 63dbac82c44a..27b4881f2bbf 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , makeWrapper
+, nixosTests
 , python3Packages
 , stdenv
 , writeShellScript
@@ -140,6 +141,10 @@ in pythonpkgs.buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) mealie;
+  };
+
   meta = with lib; {
     description = "A self hosted recipe manager and meal planner";
     longDescription = ''
