From: "positiveEV" <50848762+positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovn: fix missing ovsdb binaries
Date: Thu, 09 Jan 2025 20:38:21 +0000
Message-ID: <372478.patch.c764201fd077@nixpkgs.nixlore.dev>
In-Reply-To: <372478@nixpkgs.nixlore.dev>
References: <372478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372478/commits/c764201fd0779f82800fa88c2ab55b5ffb62a0a2
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 5ba29b443ff4..8408f9301b3c 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -71,6 +71,9 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -vp $out/share/openvswitch/scripts
     mkdir -vp $out/etc/ovn
+    cp ovs/ovsdb/ovsdb-client $out/share/openvswitch/scripts
+    cp ovs/ovsdb/ovsdb-server $out/share/openvswitch/scripts
+    cp ovs/ovsdb/ovsdb-tool $out/share/openvswitch/scripts
     cp ovs/utilities/ovs-appctl $out/share/openvswitch/scripts
     cp ovs/utilities/ovs-vsctl $out/share/openvswitch/scripts
     cp ovs/utilities/ovs-lib $out/share/openvswitch/scripts
