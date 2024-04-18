From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests/grist-core: init
Date: Thu, 18 Apr 2024 09:21:32 +0000
Message-ID: <305019.patch.84903ddd2de8@nixpkgs.nixlore.dev>
In-Reply-To: <305019@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019/commits/84903ddd2de8a8a4c5c65f55a32fb2f59a639f99
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic smoketest for the gVisor sandboxing.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/grist-core.nix             | 20 ++++++++++++++++++++
 pkgs/by-name/gr/grist-core/package.nix | 13 ++++++++++++-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/grist-core.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ba876fe31fc0..d20b73e9241d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -354,6 +354,7 @@ in {
   gitolite = handleTest ./gitolite.nix {};
   gitolite-fcgiwrap = handleTest ./gitolite-fcgiwrap.nix {};
   glusterfs = handleTest ./glusterfs.nix {};
+  grist-core = handleTest ./grist-core.nix {};
   gnome = handleTest ./gnome.nix {};
   gnome-extensions = handleTest ./gnome-extensions.nix {};
   gnome-flashback = handleTest ./gnome-flashback.nix {};
diff --git a/nixos/tests/grist-core.nix b/nixos/tests/grist-core.nix
new file mode 100644
index 000000000000..eb5af03bfcd0
--- /dev/null
+++ b/nixos/tests/grist-core.nix
@@ -0,0 +1,20 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+with lib;
+
+{
+  name = "grist";
+  meta.maintainers = with maintainers; [ soyouzpanda ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.grist-core.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("grist-core.service")
+    machine.wait_for_open_port(8484)
+    machine.succeed("curl --fail http://[::1]:8484")
+  '';
+})
diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index e2617faf4b37..51e3d752fb5c 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -13,6 +13,7 @@
 , coreutils
 , libfaketime
 , gvisor
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -74,7 +75,12 @@ stdenv.mkDerivation rec {
       wrapt
     ];
 
-  passthru.pythonEnv = python3.withPackages (_: propagatedBuildInputs);
+  passthru = {
+    pythonEnv = python3.withPackages (_: propagatedBuildInputs);
+    tests = {
+      inherit (nixosTests) grist-core;
+    };
+  };
 
   postPatch = ''
     rm .yarnrc
@@ -122,6 +128,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  postFixup = ''
+    substituteInPlace $out/sandbox/run.sh \
+      --replace-fail './sandbox/gvisor/get_checkpoint_path.sh' "$out/sandbox/gvisor/get_checkpoint_path.sh"
+  '';
+
   meta = {
     description = "Grist is the evolution of spreadsheets";
     homepage = "https://github.com/gristlabs/grist-core";
