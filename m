From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.k3s.{single-node,multi-node}: enable check-config for aarch64
Date: Fri, 20 Sep 2024 16:05:12 +0000
Message-ID: <343296.patch.05e13bffe19c@nixpkgs.nixlore.dev>
In-Reply-To: <343296@nixpkgs.nixlore.dev>
References: <343296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343296/commits/05e13bffe19c8ccd425761798fba120242bac5f3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/k3s/multi-node.nix  | 4 +---
 nixos/tests/k3s/single-node.nix | 5 +----
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
index 5fe106453f30..bc06ad858d8c 100644
--- a/nixos/tests/k3s/multi-node.nix
+++ b/nixos/tests/k3s/multi-node.nix
@@ -195,9 +195,7 @@ import ../make-test-python.nix (
       server.wait_until_succeeds("k3s kubectl get node agent")
 
       for m in machines:
-          # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
-          if not is_aarch64:
-              m.succeed("k3s check-config")
+          m.succeed("k3s check-config")
           m.succeed(
               "${pauseImage} | k3s ctr image import -"
           )
diff --git a/nixos/tests/k3s/single-node.nix b/nixos/tests/k3s/single-node.nix
index 145bce324299..b72936b4ab6a 100644
--- a/nixos/tests/k3s/single-node.nix
+++ b/nixos/tests/k3s/single-node.nix
@@ -83,10 +83,7 @@ import ../make-test-python.nix (
         machine.wait_for_unit("k3s")
         machine.succeed("kubectl cluster-info")
         machine.fail("sudo -u noprivs kubectl cluster-info")
-      '' # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
-      + lib.optionalString (!pkgs.stdenv.isAarch64) ''machine.succeed("k3s check-config")''
-      + ''
-
+        machine.succeed("k3s check-config")
         machine.succeed(
             "${pauseImage} | ctr image import -"
         )
