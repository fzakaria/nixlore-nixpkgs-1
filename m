From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/mopidy: fmt
Date: Thu, 14 Nov 2024 22:41:35 +0000
Message-ID: <356021.patch.dddc9d800a91@nixpkgs.nixlore.dev>
In-Reply-To: <356021@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021/commits/dddc9d800a911d7bcb58bc379a6e0bcff972c49c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mopidy.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/mopidy.nix b/nixos/tests/mopidy.nix
index bbc46b525ce5..e8447af8c75a 100644
--- a/nixos/tests/mopidy.nix
+++ b/nixos/tests/mopidy.nix
@@ -1,12 +1,17 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "mopidy";
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "mopidy";
 
-  nodes.machine = { ... }: {
-    services.mopidy.enable = true;
-  };
+    nodes.machine =
+      { ... }:
+      {
+        services.mopidy.enable = true;
+      };
 
-  testScript = ''
-    machine.wait_for_unit("mopidy")
-    machine.wait_for_open_port(6680)
-  '';
-})
+    testScript = ''
+      machine.wait_for_unit("mopidy")
+      machine.wait_for_open_port(6680)
+    '';
+  }
+)
