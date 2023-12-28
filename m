From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixosTests.slurm: .override { extraModuels = [ ... ]; }
Date: Thu, 28 Dec 2023 14:55:10 +0000
Message-ID: <277349.patch.b77038129cec@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/b77038129cecb8dbfcb329fb7e829bd2a53e6db4
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...allows re-using the virtual SLURM cluster set-up out-of-tree,
adding variants of the tests with e.g. different MPI implementations,
etc
---
 nixos/tests/all-tests.nix     | 2 +-
 nixos/tests/slurm/default.nix | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/slurm/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cf2e8b971203..c7e90b154ebc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -780,7 +780,7 @@ in {
   simple = handleTest ./simple.nix {};
   sing-box = handleTest ./sing-box.nix {};
   slimserver = handleTest ./slimserver.nix {};
-  slurm = runTest ./slurm/test.nix;
+  slurm = makeOverridable (import ./slurm/default.nix) { inherit runTest; };
   smokeping = handleTest ./smokeping.nix {};
   snmpd = handleTest ./snmpd.nix {};
   snapcast = handleTest ./snapcast.nix {};
diff --git a/nixos/tests/slurm/default.nix b/nixos/tests/slurm/default.nix
new file mode 100644
index 000000000000..c1e06c25035a
--- /dev/null
+++ b/nixos/tests/slurm/default.nix
@@ -0,0 +1,7 @@
+{
+  runTest,
+  extraModules ? [ ],
+}:
+
+runTest
+  { imports = extraModules ++ [ ./test.nix ]; }
