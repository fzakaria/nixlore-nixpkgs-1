From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvswitch: add updateScript
Date: Thu, 14 Dec 2023 02:31:48 +0000
Message-ID: <274125.patch.e4e5d5062359@nixpkgs.nixlore.dev>
In-Reply-To: <274125@nixpkgs.nixlore.dev>
References: <274125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274125/commits/e4e5d5062359e595dd4a68b27d82d8e943dbdda0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/openvswitch/generic.nix |  2 ++
 pkgs/os-specific/linux/openvswitch/update.sh  | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100755 pkgs/os-specific/linux/openvswitch/update.sh

diff --git a/pkgs/os-specific/linux/openvswitch/generic.nix b/pkgs/os-specific/linux/openvswitch/generic.nix
index be4bc90fe428..a591efba8b9b 100644
--- a/pkgs/os-specific/linux/openvswitch/generic.nix
+++ b/pkgs/os-specific/linux/openvswitch/generic.nix
@@ -105,6 +105,8 @@ in stdenv.mkDerivation rec {
     pytest
   ]);
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     changelog = "https://www.openvswitch.org/releases/NEWS-${version}.txt";
     description = "A multilayer virtual switch";
diff --git a/pkgs/os-specific/linux/openvswitch/update.sh b/pkgs/os-specific/linux/openvswitch/update.sh
new file mode 100755
index 000000000000..322ec0820e98
--- /dev/null
+++ b/pkgs/os-specific/linux/openvswitch/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i nu -p common-updater-scripts
+
+let tags = list-git-tags --url=https://github.com/openvswitch/ovs | lines | sort --natural | str replace v ''
+
+let latest = $tags | last
+let lts = $tags | find --regex "2\\.17.*" | last
+
+let current_latest = nix eval --raw -f default.nix openvswitch.version | str trim
+let current_lts = nix eval --raw -f default.nix openvswitch-lts.version | str trim
+
+if $latest != $current_latest {
+  update-source-version openvswitch $latest $"--file=(pwd)/pkgs/os-specific/linux/openvswitch/default.nix"
+}
+
+if $lts != $current_lts {
+  update-source-version openvswitch-lts $lts $"--file=(pwd)/pkgs/os-specific/linux/openvswitch/lts.nix"
+}
+
+[
+  {release: latest, before: $current_latest, after: $latest},
+  {release: lts, before: $current_lts, after: $lts}
+]
