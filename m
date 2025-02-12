From: "The one with the braid" <info@braid.business>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: add patch removing const statement
Date: Wed, 12 Feb 2025 15:56:30 +0000
Message-ID: <381493.patch.ff7cb9af91be@nixpkgs.nixlore.dev>
In-Reply-To: <381493@nixpkgs.nixlore.dev>
References: <381493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381493/commits/ff7cb9af91be4172227521fd792891ee8d8b628b
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: The one with the braid <info@braid.business>
---
 pkgs/by-name/ol/olm/no-const.patch | 25 +++++++++++++++++++++++++
 pkgs/by-name/ol/olm/package.nix    |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ol/olm/no-const.patch

diff --git a/pkgs/by-name/ol/olm/no-const.patch b/pkgs/by-name/ol/olm/no-const.patch
new file mode 100644
index 000000000000..6c24d4ae1462
--- /dev/null
+++ b/pkgs/by-name/ol/olm/no-const.patch
@@ -0,0 +1,25 @@
+diff --git a/include/olm/list.hh b/include/olm/list.hh
+index 6906c87..952dee3 100644
+--- a/include/olm/list.hh
++++ b/include/olm/list.hh
+@@ -99,7 +99,7 @@ public:
+             return *this;
+         }
+         T * this_pos = _data;
+-        T * const other_pos = other._data;
++        T * other_pos = other._data;
+         while (other_pos != other._end) {
+             *this_pos = *other;
+             ++this_pos;
+diff --git a/include/olm/olm_export.h b/include/olm/olm_export.h
+index e8f3596..ca55fe9 100644
+--- a/include/olm/olm_export.h
++++ b/include/olm/olm_export.h
+@@ -33,6 +33,7 @@
+ #  define OLM_DEPRECATED_NO_EXPORT OLM_NO_EXPORT OLM_DEPRECATED
+ #endif
+ 
++/* NOLINTNEXTLINE(readability-avoid-unconditional-preprocessor-if) */
+ #if 0 /* DEFINE_NO_DEPRECATED */
+ #  ifndef OLM_NO_DEPRECATED
+ #    define OLM_NO_DEPRECATED
diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
index ea63963a7195..65380f4897bc 100644
--- a/pkgs/by-name/ol/olm/package.nix
+++ b/pkgs/by-name/ol/olm/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  patches = [ ./no-const.patch ];
+
   postPatch = ''
     substituteInPlace olm.pc.in \
       --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
