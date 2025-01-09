From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dssi: fix incompatible pointer type caused by #365887
Date: Thu, 09 Jan 2025 08:01:35 +0000
Message-ID: <372307.patch.767f9f149c3e@nixpkgs.nixlore.dev>
In-Reply-To: <372307@nixpkgs.nixlore.dev>
References: <372307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372307/commits/767f9f149c3ede26506af1b24cb19d92de83d1ec
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dssi/dssi-liblo.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/ds/dssi/package.nix      |  4 ++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ds/dssi/dssi-liblo.patch

diff --git a/pkgs/by-name/ds/dssi/dssi-liblo.patch b/pkgs/by-name/ds/dssi/dssi-liblo.patch
new file mode 100644
index 000000000000..91ef71699b13
--- /dev/null
+++ b/pkgs/by-name/ds/dssi/dssi-liblo.patch
@@ -0,0 +1,22 @@
+diff --git a/jack-dssi-host/jack-dssi-host.c b/jack-dssi-host/jack-dssi-host.c
+index f32ae69..119fe5a 100644
+--- a/jack-dssi-host/jack-dssi-host.c
++++ b/jack-dssi-host/jack-dssi-host.c
+@@ -119,7 +119,7 @@ LADSPA_Data get_port_default(const LADSPA_Descriptor *plugin, int port);
+ void osc_error(int num, const char *m, const char *path);
+ 
+ int osc_message_handler(const char *path, const char *types, lo_arg **argv, int
+-		      argc, void *data, void *user_data) ;
++		      argc, struct lo_message_ *data, void *user_data) ;
+ int osc_debug_handler(const char *path, const char *types, lo_arg **argv, int
+ 		      argc, void *data, void *user_data) ;
+ 
+@@ -1919,7 +1919,7 @@ int osc_debug_handler(const char *path, const char *types, lo_arg **argv,
+ }
+ 
+ int osc_message_handler(const char *path, const char *types, lo_arg **argv,
+-                        int argc, void *data, void *user_data)
++                        int argc, struct lo_message_ *data, void *user_data)
+ {
+     int i;
+     d3h_instance_t *instance = NULL;
diff --git a/pkgs/by-name/ds/dssi/package.nix b/pkgs/by-name/ds/dssi/package.nix
index 9e55c6f66a35..0e56190f1ac1 100644
--- a/pkgs/by-name/ds/dssi/package.nix
+++ b/pkgs/by-name/ds/dssi/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
     sha256 = "0kl1hzhb7cykzkrqcqgq1dk4xcgrcxv0jja251aq4z4l783jpj7j";
   };
 
+  patches = [
+    ./dssi-liblo.patch
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
