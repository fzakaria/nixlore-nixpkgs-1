From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bee: move to pkgs/by-name
Date: Tue, 26 Mar 2024 12:55:05 +0000
Message-ID: <299178.patch.7b9dc63ae0a3@nixpkgs.nixlore.dev>
In-Reply-To: <299178@nixpkgs.nixlore.dev>
References: <299178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299178/commits/7b9dc63ae0a39780af3d70bb80d6eda8937a2c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/bee/bee.nix | 56 ------------------------
 pkgs/by-name/be/bee/package.nix          | 56 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/networking/bee/bee.nix
 create mode 100644 pkgs/by-name/be/bee/package.nix

diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
deleted file mode 100644
index 9fd7752b2c2e..000000000000
--- a/pkgs/applications/networking/bee/bee.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-}:
-
-buildGoModule rec {
-  pname = "bee";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "ethersphere";
-    repo = "bee";
-    rev = "v${version}";
-    sha256 = "sha256-gZDmFufk/zBftQe7Ju4rDpZqw0hm2nf9YQg1Oa8540s=";
-  };
-
-  vendorHash = "sha256-GpazHMQ8xZ6P7mADvsG3bXxDxEWnCJRIsBwDnL/McZA=";
-
-  subPackages = [ "cmd/bee" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/ethersphere/bee.version=${version}"
-    "-X github.com/ethersphere/bee/pkg/api.Version=5.2.0"
-    "-X github.com/ethersphere/bee/pkg/api.DebugVersion=4.1.0"
-    "-X github.com/ethersphere/bee/pkg/p2p/libp2p.reachabilityOverridePublic=false"
-    "-X github.com/ethersphere/bee/pkg/postage/listener.batchFactorOverridePublic=5"
-  ];
-
-  CGO_ENABLED = 0;
-
-  postInstall = ''
-    mkdir -p $out/lib/systemd/system
-    cp packaging/bee.service $out/lib/systemd/system/
-    cp packaging/bee-get-addr $out/bin/
-    chmod +x $out/bin/bee-get-addr
-    patchShebangs $out/bin/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/ethersphere/bee";
-    description = "Ethereum Swarm Bee";
-    longDescription = ''
-      A decentralised storage and communication system for a sovereign digital society.
-
-      Swarm is a system of peer-to-peer networked nodes that create a decentralised storage
-      and communication service. The system is economically self-sustaining due to a built-in
-      incentive system enforced through smart contracts on the Ethereum blockchain.
-
-      Bee is a Swarm node implementation, written in Go.
-    '';
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/by-name/be/bee/package.nix b/pkgs/by-name/be/bee/package.nix
new file mode 100644
index 000000000000..9fd7752b2c2e
--- /dev/null
+++ b/pkgs/by-name/be/bee/package.nix
@@ -0,0 +1,56 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "bee";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "ethersphere";
+    repo = "bee";
+    rev = "v${version}";
+    sha256 = "sha256-gZDmFufk/zBftQe7Ju4rDpZqw0hm2nf9YQg1Oa8540s=";
+  };
+
+  vendorHash = "sha256-GpazHMQ8xZ6P7mADvsG3bXxDxEWnCJRIsBwDnL/McZA=";
+
+  subPackages = [ "cmd/bee" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ethersphere/bee.version=${version}"
+    "-X github.com/ethersphere/bee/pkg/api.Version=5.2.0"
+    "-X github.com/ethersphere/bee/pkg/api.DebugVersion=4.1.0"
+    "-X github.com/ethersphere/bee/pkg/p2p/libp2p.reachabilityOverridePublic=false"
+    "-X github.com/ethersphere/bee/pkg/postage/listener.batchFactorOverridePublic=5"
+  ];
+
+  CGO_ENABLED = 0;
+
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+    cp packaging/bee.service $out/lib/systemd/system/
+    cp packaging/bee-get-addr $out/bin/
+    chmod +x $out/bin/bee-get-addr
+    patchShebangs $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ethersphere/bee";
+    description = "Ethereum Swarm Bee";
+    longDescription = ''
+      A decentralised storage and communication system for a sovereign digital society.
+
+      Swarm is a system of peer-to-peer networked nodes that create a decentralised storage
+      and communication service. The system is economically self-sustaining due to a built-in
+      incentive system enforced through smart contracts on the Ethereum blockchain.
+
+      Bee is a Swarm node implementation, written in Go.
+    '';
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8abbe288ae7..09ca5b151504 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6560,8 +6560,6 @@ with pkgs;
 
   beanstalkd = callPackage ../servers/beanstalkd { };
 
-  bee = callPackage ../applications/networking/bee/bee.nix { };
-
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
