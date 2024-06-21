From: "Mogeko" <zhengjunyi@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rke2: include killall script in the bin
Date: Fri, 21 Jun 2024 03:37:31 +0000
Message-ID: <321410.patch.aaac31c8a45a@nixpkgs.nixlore.dev>
In-Reply-To: <321410@nixpkgs.nixlore.dev>
References: <321410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321410/commits/aaac31c8a45accc0b3bd6a632a92afebbadafcce
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `fix-systemd-unit-name.patch` to patch the killall script
---
 .../networking/cluster/rke2/builder.nix            | 11 +++++++++++
 .../cluster/rke2/fix-systemd-unit-name.patch       | 14 ++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/rke2/fix-systemd-unit-name.patch

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 285108834c1e..190251cfd716 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -7,6 +7,9 @@ lib: { rke2Version, rke2RepoSha256, rke2VendorHash, updateScript
 # Runtime dependencies
 , procps, coreutils, util-linux, ethtool, socat, iptables, bridge-utils, iproute2, kmod, lvm2
 
+# Killall Script dependencies
+, systemd, gnugrep, gnused
+
 # Testing dependencies
 , nixosTests, testers, rke2
 }:
@@ -41,6 +44,9 @@ buildGoModule rec {
     lvm2 # dmsetup
   ];
 
+  # Patch the systemd unit name to be `rke2.service`.
+  patches = [ ./fix-systemd-unit-name.patch ];
+
   # See: https://github.com/rancher/rke2/blob/e7f87c6dd56fdd76a7dab58900aeea8946b2c008/scripts/build-binary#L27-L38
   ldflags = [
     "-w"
@@ -72,6 +78,11 @@ buildGoModule rec {
     install -D $GOPATH/bin/rke2 $out/bin/rke2
     wrapProgram $out/bin/rke2 \
       --prefix PATH : ${lib.makeBinPath buildInputs}
+
+    install -D ./bundle/bin/rke2-killall.sh $out/bin/rke2-killall.sh
+    wrapProgram $out/bin/rke2-killall.sh \
+      --prefix PATH : ${lib.makeBinPath [ systemd gnugrep gnused ]} \
+      --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
 
   doCheck = false;
diff --git a/pkgs/applications/networking/cluster/rke2/fix-systemd-unit-name.patch b/pkgs/applications/networking/cluster/rke2/fix-systemd-unit-name.patch
new file mode 100644
index 000000000000..c7b5c4490873
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/fix-systemd-unit-name.patch
@@ -0,0 +1,14 @@
+diff --git a/bundle/bin/rke2-killall.sh b/bundle/bin/rke2-killall.sh
+index 1099ad90..db8a7ea9 100755
+--- a/bundle/bin/rke2-killall.sh
++++ b/bundle/bin/rke2-killall.sh
+@@ -54,8 +54,7 @@ export PATH=$PATH:/var/lib/rancher/rke2/bin
+ 
+ set -x
+ 
+-systemctl stop rke2-server.service || true
+-systemctl stop rke2-agent.service || true
++systemctl stop rke2.service || true
+ 
+ killtree $({ set +x; } 2>/dev/null; getshims; set -x)
+ 
