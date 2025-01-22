From: "positiveEV" <positiveEV@noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] ovn: fix more missing ovs binaries
Date: Wed, 22 Jan 2025 21:29:10 +0000
Message-ID: <375938.patch.ae9cd407a9a4@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/ae9cd407a9a425880998808d5197a579c04ed4fe
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovn/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 4cfe1abf7965..98b0e8137cbf 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -47,14 +47,16 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     pushd ovs
     ./boot.sh
-    ./configure
+    ./configure --with-dbdir=/var/lib/openvswitch
     make -j $NIX_BUILD_CORES
     popd
   '';
 
   configureFlags = [
     "--localstatedir=/var"
+    "--sharedstatedir=/var"
     "--with-dbdir=/var/lib/ovn"
+    "--sbindir=$(out)/bin"
     "--enable-ssl"
   ];
 
@@ -71,14 +73,20 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -vp $out/share/openvswitch/scripts
     mkdir -vp $out/etc/ovn
-    cp ovs/ovsdb/ovsdb-client $out/share/openvswitch/scripts
-    cp ovs/ovsdb/ovsdb-server $out/share/openvswitch/scripts
-    cp ovs/ovsdb/ovsdb-tool $out/share/openvswitch/scripts
-    cp ovs/utilities/ovs-appctl $out/share/openvswitch/scripts
-    cp ovs/utilities/ovs-vsctl $out/share/openvswitch/scripts
+    cp ovs/ovsdb/ovsdb-client $out/bin
+    cp ovs/ovsdb/ovsdb-server $out/bin
+    cp ovs/ovsdb/ovsdb-tool $out/bin
+    cp ovs/vswitchd/ovs-vswitchd $out/bin
+    cp ovs/utilities/ovs-appctl $out/bin
+    cp ovs/utilities/ovs-vsctl $out/bin
+    cp ovs/utilities/ovs-ctl $out/share/openvswitch/scripts
     cp ovs/utilities/ovs-lib $out/share/openvswitch/scripts
-    sed -i "s#/usr/local/bin#$out/share/openvswitch/scripts#g" $out/share/openvswitch/scripts/ovs-lib
-    sed -i "s#/usr/local/sbin#$out/share/openvswitch/scripts#g" $out/share/openvswitch/scripts/ovs-lib
+    cp ovs/utilities/ovs-kmod-ctl $out/share/openvswitch/scripts
+    cp ovs/vswitchd/vswitch.ovsschema $out/share/openvswitch
+    sed -i "s#/usr/local/etc#/var/lib#g" $out/share/openvswitch/scripts/ovs-lib
+    sed -i "s#/usr/local/bin#$out/bin#g" $out/share/openvswitch/scripts/ovs-lib
+    sed -i "s#/usr/local/sbin#$out/bin#g" $out/share/openvswitch/scripts/ovs-lib
+    sed -i "s#/usr/local/share#$out/share#g" $out/share/openvswitch/scripts/ovs-lib
     sed -i '/chown -R $INSTALL_USER:$INSTALL_GROUP $ovn_etcdir/d' $out/share/ovn/scripts/ovn-ctl
   '';
 
