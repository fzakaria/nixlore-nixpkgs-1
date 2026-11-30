From: "cfinn" <cfinn68916@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] overpass-api: add experimental tests
Date: Mon, 30 Nov 2026 23:03:38 +0000
Message-ID: <595836.patch.366abcb85161@nixpkgs.nixlore.dev>
In-Reply-To: <595836@nixpkgs.nixlore.dev>
References: <595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595836/commits/366abcb85161c1624c2d1d4f9cacc8022d3f7f78
X-GitHub-Login: cfinn68916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cfinn <cfinn68916@proton.me>
---
 pkgs/by-name/ov/overpass-api/.editorconfig    |   5 +
 pkgs/by-name/ov/overpass-api/package.nix      |   6 ++
 .../ov/overpass-api/test-data/README.md       |  12 +++
 .../ov/overpass-api/test-data/areas.osm3s     |  32 ++++++
 .../overpass-api/test-data/areas_delta.osm3s  |  37 +++++++
 .../ov/overpass-api/test-data/test.osm.pbf    | Bin 0 -> 736 bytes
 .../overpass-api/test-data/test.osm.pbf.md5   |   1 +
 .../test-data/updates/000/000/002.state.txt   |   3 +
 .../test-data/updates/000/000/003.state.txt   |   3 +
 .../test-data/updates/000/000/004.osc.gz      | Bin 0 -> 1022 bytes
 .../test-data/updates/000/000/004.state.txt   |   3 +
 .../test-data/updates/000/000/005.osc.gz      | Bin 0 -> 378 bytes
 .../test-data/updates/000/000/005.state.txt   |   3 +
 pkgs/by-name/ov/overpass-api/tests.nix        |  94 ++++++++++++++++++
 14 files changed, 199 insertions(+)
 create mode 100644 pkgs/by-name/ov/overpass-api/.editorconfig
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/README.md
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/areas.osm3s
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/areas_delta.osm3s
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf.md5
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/002.state.txt
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/003.state.txt
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.osc.gz
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.state.txt
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.osc.gz
 create mode 100644 pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.state.txt
 create mode 100644 pkgs/by-name/ov/overpass-api/tests.nix

diff --git a/pkgs/by-name/ov/overpass-api/.editorconfig b/pkgs/by-name/ov/overpass-api/.editorconfig
new file mode 100644
index 000000000000..faf25e2f7e54
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/.editorconfig
@@ -0,0 +1,5 @@
+[*.osm.pbf]
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
+charset = unset
diff --git a/pkgs/by-name/ov/overpass-api/package.nix b/pkgs/by-name/ov/overpass-api/package.nix
index e87ad61a12ed..b5f7f0601296 100644
--- a/pkgs/by-name/ov/overpass-api/package.nix
+++ b/pkgs/by-name/ov/overpass-api/package.nix
@@ -18,6 +18,7 @@
   rsync,
   inotify-tools,
   bash,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests.fulltest = import ./tests.nix {
+    inherit testers;
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "API to perform queries on OpenStreetMap data";
     homepage = "https://github.com/b1tw153/Overpass-API";
diff --git a/pkgs/by-name/ov/overpass-api/test-data/README.md b/pkgs/by-name/ov/overpass-api/test-data/README.md
new file mode 100644
index 000000000000..53f5bff08ff6
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/README.md
@@ -0,0 +1,12 @@
+# Creating the test data
+First, write two OSM data files, `v4.osm` and `v5.osm`. `v4.osm` will be used to initialize the database, and `v5.osm` will be used to test its ability to apply diffs. Then run the following commands:
+```
+osmium cat v4.osm \
+  --output-header=replicationTimestamp=2026-12-02T12:00:00Z \
+  --output-header=replicationSequenceNumber=4 \
+  --output-header=replicationBaseUrl=http://extract_server/updates/ \
+  -o test.osm.pbf
+osmium cat v4.osm -o 004.osc.gz
+osmium derive-changes v4.osm v5.osm -o 005.osc.gz
+```
+
diff --git a/pkgs/by-name/ov/overpass-api/test-data/areas.osm3s b/pkgs/by-name/ov/overpass-api/test-data/areas.osm3s
new file mode 100644
index 000000000000..616b428d7f3e
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/areas.osm3s
@@ -0,0 +1,32 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<osm-script timeout="86400" element-limit="4294967296">
+
+<union>
+  <query type="relation">
+    <has-kv k="type" v="multipolygon"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <has-kv k="type" v="boundary"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <has-kv k="admin_level"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <has-kv k="postal_code"/>
+  </query>
+  <query type="relation">
+    <has-kv k="addr:postcode"/>
+  </query>
+</union>
+<foreach into="pivot">
+  <union>
+    <recurse type="relation-way" from="pivot"/>
+    <recurse type="way-node"/>
+  </union>
+  <make-area pivot="pivot" return-area="no"/>
+</foreach>
+
+</osm-script>
diff --git a/pkgs/by-name/ov/overpass-api/test-data/areas_delta.osm3s b/pkgs/by-name/ov/overpass-api/test-data/areas_delta.osm3s
new file mode 100644
index 000000000000..416ad66c6e1a
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/areas_delta.osm3s
@@ -0,0 +1,37 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<osm-script timeout="86400" element-limit="4294967296">
+
+<union>
+  <query type="relation">
+    <changed since="{{area_version}}" until="{{area_version}}"/>
+    <has-kv k="type" v="multipolygon"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <changed since="{{area_version}}" until="{{area_version}}"/>
+    <has-kv k="type" v="boundary"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <changed since="{{area_version}}" until="{{area_version}}"/>
+    <has-kv k="admin_level"/>
+    <has-kv k="name"/>
+  </query>
+  <query type="relation">
+    <changed since="{{area_version}}" until="{{area_version}}"/>
+    <has-kv k="postal_code"/>
+  </query>
+  <query type="relation">
+    <changed since="{{area_version}}" until="{{area_version}}"/>
+    <has-kv k="addr:postcode"/>
+  </query>
+</union>
+<foreach into="pivot">
+  <union>
+    <recurse type="relation-way" from="pivot"/>
+    <recurse type="way-node"/>
+  </union>
+  <make-area pivot="pivot" return-area="no"/>
+</foreach>
+
+</osm-script>
diff --git a/pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf b/pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf
new file mode 100644
index 0000000000000000000000000000000000000000..37a07d513a792444af0f1d819bada84ce2a58f5a
GIT binary patch
literal 736
zcmZQzVBqEA^bhv+NKH&hEt0Sh(2+8!m=pZyv;H|=zjGdEeXsBuUoZ}SROES9+wbdX
ze^1@Kq$g+f&z;pdd)54k@s<n53=9Svd7~K^7<jnY{eyj75=#;#8khv`F-!eoteEpS
z>0#1?B!OM0bV@pBdN;Rrc5-rV-rykNFsYxD>A)hNsOu6tO(Z&5oUC}crOiGW39v6Q
z=?FQoz-5b<F0YzWsMXK8GwbtIKUd|x<-H|zir+Ofj-#u#T+nvi=R5V=-pAhlpYv{Z
z<^NOpVgJ{D4|{vT>zHy+@r~JL1~==Hrq-WczIo!w7gy8g1uNa{zR4H=q-x3UOtJp(
z4{w(RPro_MFitG~gvHt1NeMq(4mv+&|50x6?y3FGX3al5i_g@o?0$KjcY4;l>GSnZ
zY)DtTyy}Ve9e){rj@7k~dty(YzO8TYT;}-O$2Q^h8-0JAFHE2QfU8|$ku4v?AHM(#
z)bKdKC~${KY8PY0oYKCtyiE=QZZ{Ld+DsQbbosV`O}~w8PjoZyf;Af^CLHqTiH&Gl
z8qoHX<3;Xandf`+p9#Asa_-u)%cFEA=kDOI8w!f%K0Uug__WtmtI*WNlbt>+^IBJa
z@UwgL>Ib|<-Z}|BMjbUtum4@G7hAY>GvBvPWrh!q4VDN0bAOv7;CHCaAVEXYoTY~$
z!0m|oJ_C!R7SkLg@^%>W9Xl+(Q$1hnp~M~A!}&Inlk$({C$~-rQ_~dOqi=M`>OZP~
zmNN=0Vw744ieIe<Ne_}VSL%2?edKXU|E#yC&Z;L#C%w<GemZTu**I9pTWF_+<C>-`
zQ_i^P?K?8%&Y3-D9!*+wWYU>UA$s2y{CU*#XO56wpMx{EuyAs+x8B7oHrgvz^f^_e
z6&BUS6{g8ukh=Eg(xfX&ingk<d~S+iZfa>_VVYrTW@UVSs&;&Cjm*M)cM>Ki1SDK|
XP?YrO*|(%g$vjC(DJ%@K7c~0;XKhG%

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf.md5 b/pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf.md5
new file mode 100644
index 000000000000..38ce5f705c12
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/test.osm.pbf.md5
@@ -0,0 +1 @@
+a31c885410e6c10e79681b63792e2e89  test.osm.pbf
diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/002.state.txt b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/002.state.txt
new file mode 100644
index 000000000000..c9d7542a9095
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/002.state.txt
@@ -0,0 +1,3 @@
+#Wed Dec 02 10:00:00 UTC 2026
+sequenceNumber=2
+timestamp=2026-12-02T10\:10\:00Z
diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/003.state.txt b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/003.state.txt
new file mode 100644
index 000000000000..79280565332e
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/003.state.txt
@@ -0,0 +1,3 @@
+#Wed Dec 02 11:00:00 UTC 2026
+sequenceNumber=3
+timestamp=2026-12-02T11\:10\:00Z
diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.osc.gz b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.osc.gz
new file mode 100644
index 0000000000000000000000000000000000000000..f5544910bd21c3b3c10068ac08f317c1ef4066cb
GIT binary patch
literal 1022
zcmb2|=3oE==B1Io`L`_u_C62i*!ASn4H>?6dDl5|TyJW{V|6x|tES~DZWHk++Wqsp
zx211VVDNUeMj4q|PiFUjPjkEWcKQEryC2Pd|7%xn*!2wp*IV=DZk6863A<ij|MT&&
zxcXhYcjf;6`#kq*&Y#=&f^<qEb7~&%&dS&wD!J`S`(Gik1o1_Cc58LrZa){^EN|ad
zKdbC*chz34)Sq>nQ;r6_ueA^Pz5GM(gkNk=dMCs?)QKql`5P^^J1b(Um+qD=DRX$a
zAD@(dEp|!MHRW_FPvc7gjU_z_Qx;mboNAbH&;Q)6pMR$at1ezH5H-WH>7?U^Kskja
zX?%&B=gd&zNPQ}EaH+D!9LEV)ia7)<CHfXQWOnkn^=WV{m*_aB!KUmi>XPN9Ii=5=
zJ>>)wLukuEPG+Mij0%QaQ@0*SSdx7>A~T`Mk+FGk=q?MMrehq33)gssw{HtNcV~jn
zO4;(INgA0+90?uTmpfNCU%Xr-H{*>(Pf1v&NtqU(uA>pFxybYso|jLyJj!xfx8iik
zvn<1`#HK`<%Rf`B3QsES)NCo9CCI+)`kjq3en%4<x<!@=PhWENSGht_M|Oi!A;%-7
zsd0tP77DXmOHQyiPgLw%@NormP(ka=<wjNtQax#A23?0w%;fH!(WT6z(w8Z#wU}8e
zF{dYShTdwUs0Bh*Qraa4&DoUqMntkSNE|kD4NvV^z#&l>E|IchwNYAtq<t>OVhPSw
zJ&Gc&9qca2Gt9hCUe)rEPrJpumNQx4F}td_z+3?f-8XKGiygee5@uZ4VwEb|<zW28
z;L=q`2PLUBPRAst23r+-uFTxZW!(R0hWE)cM;jc|x)eV=+4;Eo>mMV9xV8^PRa**U
zOa8t7p|O9?TE)%FW|$^j^LsD7%J<_At@r$2^ZuABMeNd=U;F>rVIvE{oyCgv=^xq*
zPa0+SMRNOhes-Pw{CsQD%-ctvvhQGFoUZsFh-Iebt_`;5KJHXuoUZ!dl1gIUzisz&
znk(I3Ti?H)eV?avtM&7vt*X!VNalCPq^YbHKC4?aabir$gvVO{l#HCiZEfatpKOi&
z@I9$1#%DsZcF?lF)Bo8StuLB$M<klxl3iqa=F!xs!kJ+)%S4wme%0p8zwP|~e4AGI
z(IZc1?f4-mZog>rwWq5l@9+^2FL~7T@7<l1rE~fJTF#hqwc>kS{rlZX6?LChe>(Bz
zx>sz;TfH?~+YgqjoBe&$@atxye2oOZ%+7-Qa<fXW+8R%({F`<sZ0+~b;O~wp&VSFI
zH#fif@9Dn%x9V=cYx~*v{%i8yb#1S9y!PLasNr-xzxvbbU#au+?f&if;QZ15uKgC@
kc=Puc>wABG%sukyYw3}<pWc=pyL<IN%l6oXOp*)?0J+=jYybcN

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.state.txt b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.state.txt
new file mode 100644
index 000000000000..cd88b1e03063
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/004.state.txt
@@ -0,0 +1,3 @@
+#Wed Dec 02 12:00:00 UTC 2026
+sequenceNumber=4
+timestamp=2026-12-02T12\:10\:00Z
diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.osc.gz b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.osc.gz
new file mode 100644
index 0000000000000000000000000000000000000000..ea62ea1d5da8464490e0c6e4dc887e92d752e828
GIT binary patch
literal 378
zcmb2|=3oE==B1Ml7Bwpfw7sw7YU@@P?J&JD@yUgmc8*mqRh^YL`mh>#TzdAF+sx2&
zYrC59xsKQSf4|-Du=7U{?+xzTUW+4Jghdz^USBq8SK7tXpDdSMOtRDTT|MvK&ULQq
zTQyE9u4omTW}PhgMQCTRrk{bYz#M-Djq70r>W41XX9RO9XtOOhu2|QkSP;~Ct#E7V
z1cgb*XB_F!`S?Xp@&6vD3kAm$rm0#klsvbBzvavfF;2~8m5v5J>^xQc%IDWh@=Ht<
zbSt!GZhxZ9a;i&F$@#lN+LP-mGVESU&i`{k(cq{2BXwJoNJee5yJgD`E68$-DLdvD
zx>QD9{wP&r@MGI#UyEt`V%hi?y`8({-l@XOR{4hVOP0H@&JcR#8}WcI`rv}~y#2ku
zwrAF4B=_#hc<&`w_HM=Z<DX`1nEprq@6MXSAZz0<a!2Oozt)Y|$tTyo>hyfaHD^}|
lN^dW+UVZ+u)!7xh7ruPiH7&FL=<~_>rH}V)6k}mv003UwuMz+N

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.state.txt b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.state.txt
new file mode 100644
index 000000000000..7998f8ff9892
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/test-data/updates/000/000/005.state.txt
@@ -0,0 +1,3 @@
+#Wed Dec 02 13:00:00 UTC 2026
+sequenceNumber=5
+timestamp=2026-12-02T13\:00\:00Z
diff --git a/pkgs/by-name/ov/overpass-api/tests.nix b/pkgs/by-name/ov/overpass-api/tests.nix
new file mode 100644
index 000000000000..e66de8773550
--- /dev/null
+++ b/pkgs/by-name/ov/overpass-api/tests.nix
@@ -0,0 +1,94 @@
+{
+  testers,
+  package,
+  ...
+}:
+
+# We want to test multiple things:
+# - Initializing the database from an extract file
+# - Running the dispatcher and executing a query
+# - Querying the database using areas (since they are managed separately)
+# - Updating the database
+# For items 1 and 4, we need a http server overpass can download the planet file and updates from, so we spawn a second VM with NGINX to server it
+testers.runNixOSTest {
+  name = "test-overpass-api";
+  nodes.overpass = { pkgs, ... }: {
+    environment.systemPackages = [
+      pkgs.jq
+      package
+    ];
+    systemd.services.overpass-api = {
+      environment = {
+        OVERPASS_REPLICATE_ID = "auto";
+        OVERPASS_UPDATE_FREQUENCY = "3600";
+        OVERPASS_AREAS = "yes";
+      };
+      serviceConfig.ExecStart = ''
+        ${package}/bin/overpass_run_osm3s \
+                --db-dir=/var/lib/test_db/db \
+                --diff-dir=/var/lib/test_db/diff \
+                --diff-url=http://extract_server/updates \
+                --meta=no
+      '';
+    };
+
+  };
+  nodes.extract_server = {
+    networking.firewall.allowedTCPPorts = [ 80 ];
+    services.nginx = {
+      enable = true;
+      virtualHosts."extract_server".locations."/".root = "/var/www/";
+    };
+  };
+  testScript = ''
+    start_all()
+    # Copy the test data into the web server
+    extract_server.succeed("""
+    mkdir -p /var/www/
+    cp ${./test-data/test.osm.pbf}  /var/www/test.osm.pbf
+    cp ${./test-data/test.osm.pbf.md5} /var/www/test.osm.pbf.md5
+    cp -r ${./test-data/updates} /var/www/updates/
+    cp /var/www/updates/000/000/004.state.txt /var/www/updates/state.txt # Use an older state.txt file at the start, so we can test updates later
+    """)
+    # Make database directories, and copy in area generation rules
+    overpass.succeed("""
+    mkdir -p /var/lib/test_db/{diff/,db/rules/}
+    cp ${./test-data/areas.osm3s} /var/lib/test_db/db/rules/areas.osm3s
+    cp ${./test-data/areas_delta.osm3s} /var/lib/test_db/db/rules/areas_delta.osm3s
+    """)
+    extract_server.wait_for_unit("nginx.service")
+    # Tries to initialize the database from an extract
+    with subtest("test database initialization"):
+        overpass.succeed("""
+        ${package}/bin/overpass_import_osm_data \
+        --db-dir=/var/lib/test_db/db \
+        --diff-dir=/var/lib/test_db/diff \
+        --diff-url=http://extract_server/updates \
+        --data-source=http://extract_server/test.osm.pbf \
+        --meta=no
+        """)
+    # Tests if the database can query data by starting the database and waiting until data is received
+    with subtest("test to make sure the database can query data"):
+        overpass.start_job("overpass-api.service")
+        overpass.wait_for_unit("overpass-api.service")
+        building_count = overpass.wait_until_succeeds("echo '[out:json];way[building];out;' | ${package}/bin/overpass_osm3s_query | jq '.elements | length'")
+        assert building_count.strip() == "4", f"Expected building count is '4', got '{building_count.strip()}'. "
+    # Tests if the database can perform area queries, since those are managed differently than normal queries
+    with subtest("test to make sure the database can query data in an area"):
+        # Wait until area queries don't fail
+        overpass.wait_until_succeeds("echo '[out:json];area[name=Rosholt]->.rosholt;way[building](area.rosholt);out;' | ${package}/bin/overpass_osm3s_query | jq -er '.osm3s.timestamp_areas_base'")
+        # Verify results of an area query
+        rosholt_building_count = overpass.wait_until_succeeds("echo '[out:json];area[name=Rosholt]->.rosholt;way[building](area.rosholt);out;' | ${package}/bin/overpass_osm3s_query | jq '.elements | length'")
+        assert rosholt_building_count.strip() == "4", f"Expected building count in Rosholt is '4', got '{rosholt_building_count.strip()}'. "
+        overpass.stop_job("overpass-api.service")
+    # Tests if the database is receiving updates by repeatedly checking the reported database timestamp
+    with subtest("test to make sure the database can receive update"):
+        # Now that we want to test receiving updates, we can set state.txt to be the most recent version
+        extract_server.succeed("cp /var/www/updates/000/000/005.state.txt /var/www/updates/state.txt")
+        overpass.start_job("overpass-api.service")
+        overpass.wait_for_unit("overpass-api.service")
+        # This timestamp number is from updates/000/000/005.state.txt
+        # Since we don't know how long updates will take, just keep re-running it
+        overpass.wait_until_succeeds("echo '[out:json];way[building];out;' | ${package}/bin/overpass_osm3s_query | jq -er '.osm3s.timestamp_osm_base==\"2026-12-02T13:00:00Z\"'")
+  '';
+}
