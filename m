From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nixos/tzupdate: Add basic test
Date: Sun, 27 Apr 2025 16:45:00 +0000
Message-ID: <402315.patch.fdf05e499174@nixpkgs.nixlore.dev>
In-Reply-To: <402315@nixpkgs.nixlore.dev>
References: <402315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402315/commits/fdf05e499174a3365ac46a14d96a00fd715eb49e
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/tzupdate.nix  | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/tzupdate.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cada8eaaa0f..824ae2f0a46f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1389,6 +1389,7 @@ in
   tuxguitar = runTest ./tuxguitar.nix;
   twingate = runTest ./twingate.nix;
   typesense = handleTest ./typesense.nix { };
+  tzupdate = runTest ./tzupdate.nix;
   ucarp = handleTest ./ucarp.nix { };
   udisks2 = handleTest ./udisks2.nix { };
   ulogd = handleTest ./ulogd/ulogd.nix { };
diff --git a/nixos/tests/tzupdate.nix b/nixos/tests/tzupdate.nix
new file mode 100644
index 000000000000..a6defcfa18ea
--- /dev/null
+++ b/nixos/tests/tzupdate.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+let
+  clientNodeName = "client";
+in
+{
+  name = "tzupdate";
+
+  # TODO: Test properly:
+  # - Add server node
+  # - Add client configuration to talk to the server node
+  # - Assert that the time zone changes appropriately
+  nodes.${clientNodeName} = {
+    services.tzupdate.enable = true;
+  };
+
+  testScript = ''
+    start_all()
+    ${clientNodeName}.wait_for_unit("multi-user.target")
+  '';
+
+  meta.maintainers = [ lib.maintainers.l0b0 ];
+}
