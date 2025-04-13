From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/seasonpackarr: init
Date: Sun, 13 Apr 2025 15:47:04 +0000
Message-ID: <398394.patch.ac38030585a2@nixpkgs.nixlore.dev>
In-Reply-To: <398394@nixpkgs.nixlore.dev>
References: <398394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398394/commits/ac38030585a2d083cdd2d40af65ae109939fca0a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/seasonpackarr.nix             | 31 +++++++++++++++++++++++
 pkgs/by-name/se/seasonpackarr/package.nix |  4 +++
 3 files changed, 36 insertions(+)
 create mode 100644 nixos/tests/seasonpackarr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fac425007cb0..982aa23971df 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1188,6 +1188,7 @@ in
   sdl3 = handleTest ./sdl3.nix { };
   seafile = handleTest ./seafile.nix { };
   searx = runTest ./searx.nix;
+  seasonpackarr = runTest ./seasonpackarr.nix;
   seatd = handleTest ./seatd.nix { };
   send = runTest ./send.nix;
   service-runner = handleTest ./service-runner.nix { };
diff --git a/nixos/tests/seasonpackarr.nix b/nixos/tests/seasonpackarr.nix
new file mode 100644
index 000000000000..bc96cf4de9b2
--- /dev/null
+++ b/nixos/tests/seasonpackarr.nix
@@ -0,0 +1,31 @@
+{ lib, ... }:
+{
+  name = "seasonpackarr";
+  meta.maintainers = with lib.maintainers; [ ambroisie ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.seasonpackarr = {
+        enable = true;
+        settings = {
+          apiToken = {
+            # Use an actual secret manager in production
+            _secret = pkgs.writeText "apiToken" "someSecretTokenValue";
+          };
+        };
+      };
+    };
+
+  testScript = # python
+    ''
+      start_all()
+      machine.wait_for_unit("seasonpackarr.service")
+      machine.wait_for_open_port(42069)
+
+      with subtest("Test security"):
+          output = machine.succeed("systemd-analyze security seasonpackarr.service")
+          machine.log(output)
+          assert output[-7:-1] == "OK :-)"
+    '';
+}
diff --git a/pkgs/by-name/se/seasonpackarr/package.nix b/pkgs/by-name/se/seasonpackarr/package.nix
index f86621ac8751..01c7387f89e2 100644
--- a/pkgs/by-name/se/seasonpackarr/package.nix
+++ b/pkgs/by-name/se/seasonpackarr/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -33,6 +34,9 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script;
+    tests = {
+      inherit (nixosTests) seasonpackarr;
+    };
   };
 
   meta = with lib; {
