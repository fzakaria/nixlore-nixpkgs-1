From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdwg: add patches to make it build
Date: Fri, 27 Dec 2024 23:14:28 +0000
Message-ID: <368670.patch.5c6846ed8a89@nixpkgs.nixlore.dev>
In-Reply-To: <368670@nixpkgs.nixlore.dev>
References: <368670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368670/commits/5c6846ed8a890fcab888bbf5230f8190b459d380
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-missing-function-declaration.patch    | 13 +++++
 .../li/libdwg/define-dump-entity-handle.patch | 52 +++++++++++++++++++
 .../li/libdwg/fix-error-return-value.patch    | 13 +++++
 .../fix-incorrect-macro-definition.patch      | 13 +++++
 .../fix-return-value-for-field-xdata.patch    | 16 ++++++
 pkgs/by-name/li/libdwg/include-missing.patch  | 36 +++++++++++++
 .../li/libdwg/make-dump-error-able.patch      | 37 +++++++++++++
 .../li/libdwg/missing-ctype-include.patch     | 12 +++++
 pkgs/by-name/li/libdwg/package.nix            | 11 ++++
 9 files changed, 203 insertions(+)
 create mode 100644 pkgs/by-name/li/libdwg/add-missing-function-declaration.patch
 create mode 100644 pkgs/by-name/li/libdwg/define-dump-entity-handle.patch
 create mode 100644 pkgs/by-name/li/libdwg/fix-error-return-value.patch
 create mode 100644 pkgs/by-name/li/libdwg/fix-incorrect-macro-definition.patch
 create mode 100644 pkgs/by-name/li/libdwg/fix-return-value-for-field-xdata.patch
 create mode 100644 pkgs/by-name/li/libdwg/include-missing.patch
 create mode 100644 pkgs/by-name/li/libdwg/make-dump-error-able.patch
 create mode 100644 pkgs/by-name/li/libdwg/missing-ctype-include.patch

diff --git a/pkgs/by-name/li/libdwg/add-missing-function-declaration.patch b/pkgs/by-name/li/libdwg/add-missing-function-declaration.patch
new file mode 100644
index 000000000000..2321ab2a0e93
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/add-missing-function-declaration.patch
@@ -0,0 +1,13 @@
+diff --git a/src/decode.h b/src/decode.h
+index 81cbc71..42f3bb1 100644
+--- a/src/decode.h
++++ b/src/decode.h
+@@ -110,6 +110,8 @@ int dwg_decode_object (Bit_Chain * dat, Dwg_Object * obj);
+ 
+ int dwg_decode_entity (Bit_Chain *dat, Dwg_Object_Entity * ent);
+ 
++int dwg_decode_entity_handles (Bit_Chain *dat, Dwg_Object * obj);
++
+ int dwg_decode_nongraph (Bit_Chain *dat, Dwg_Object_Nongraph * ngr);
+ 
+ void dwg_decode_common_entity_handle_data (Bit_Chain *dat, Dwg_Object *obj);
diff --git a/pkgs/by-name/li/libdwg/define-dump-entity-handle.patch b/pkgs/by-name/li/libdwg/define-dump-entity-handle.patch
new file mode 100644
index 000000000000..784f7561115b
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/define-dump-entity-handle.patch
@@ -0,0 +1,52 @@
+diff --git a/programs/dump_entity_handle.h b/programs/dump_entity_handle.h
+new file mode 100644
+index 0000000..c36f174
+--- /dev/null
++++ b/programs/dump_entity_handle.h
+@@ -0,0 +1,22 @@
++/*****************************************************************************/
++/*  LibDWG - free implementation of the DWG file format                      */
++/*                                                                           */
++/*  Copyright (C) 2024 Gavin John                                            */
++/*                                                                           */
++/*  This library is free software, licensed under the terms of the GNU       */
++/*  General Public License as published by the Free Software Foundation,     */
++/*  either version 3 of the License, or (at your option) any later version.  */
++/*  You should have received a copy of the GNU General Public License        */
++/*  along with this program.  If not, see <http://www.gnu.org/licenses/>.    */
++/*                                                                           */
++/*****************************************************************************/
++
++/**
++ *     \file       dump_entity_handle.h
++ *     \author     written by Gavin John
++ *     \version
++ *     \copyright  GNU General Public License (version 3 or later)
++ */
++
++int
++dump_entity_handle (Bit_Chain * dat, Dwg_Object * obj);
+diff --git a/programs/dump_entity_handle.in.c b/programs/dump_entity_handle.in.c
+index 6388a62..1ce9eaa 100644
+--- a/programs/dump_entity_handle.in.c
++++ b/programs/dump_entity_handle.in.c
+@@ -25,6 +25,7 @@
+ #define FIELD_VALUE(name) _ent->name
+ 
+ #include "dwg_macro.h"
++#include "dump_entity_handle.h"
+ 
+ #define FIELD_HANDLE(name, handle_code) \
+   printf ("  " #name ": HANDLE(%1X.%d.%lu)\n",\
+diff --git a/programs/dump_objects.in.c b/programs/dump_objects.in.c
+index 4ea9de8..c44364f 100644
+--- a/programs/dump_objects.in.c
++++ b/programs/dump_objects.in.c
+@@ -26,6 +26,7 @@
+   printf ("  " #name ": " FORMAT_##type "\n", FIELD_VALUE(name))
+ 
+ #include "dwg_macro.h"
++#include "dump_entity_handle.h"
+ 
+ #define SKIP(name) dump_retzero()
+ 
diff --git a/pkgs/by-name/li/libdwg/fix-error-return-value.patch b/pkgs/by-name/li/libdwg/fix-error-return-value.patch
new file mode 100644
index 000000000000..ca0bb04f9046
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/fix-error-return-value.patch
@@ -0,0 +1,13 @@
+diff --git a/src/dwg_object.spe.c b/src/dwg_object.spe.c
+index 4c44384..a289e06 100644
+--- a/src/dwg_object.spe.c
++++ b/src/dwg_object.spe.c
+@@ -1466,7 +1466,7 @@ DWG_NONGRAPH(DICTIONARY);
+           stderr,
+           "Strange: dictionary with more than 10 thousand entries! Handle: %lu\n",
+           obj->handle.value);
+-      return;
++      return 1;
+     }
+ 
+   FIELD_TV_VECTOR(text, numitems);
diff --git a/pkgs/by-name/li/libdwg/fix-incorrect-macro-definition.patch b/pkgs/by-name/li/libdwg/fix-incorrect-macro-definition.patch
new file mode 100644
index 000000000000..b3e766756f71
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/fix-incorrect-macro-definition.patch
@@ -0,0 +1,13 @@
+diff --git a/src/dwg_object_free.in.c b/src/dwg_object_free.in.c
+index 5e9dd59..0015f20 100644
+--- a/src/dwg_object_free.in.c
++++ b/src/dwg_object_free.in.c
+@@ -78,7 +78,7 @@
+ 
+ #define HANDLE_VECTOR(name, sizefield, code) FIELD_TV(name)
+ 
+-#define FIELD_XDATA(name, size) return;
++#define FIELD_XDATA(name, size) FIELD_TV(name)
+ 
+ #define REACTORS(code) \
+   if (obj->reactors)\
diff --git a/pkgs/by-name/li/libdwg/fix-return-value-for-field-xdata.patch b/pkgs/by-name/li/libdwg/fix-return-value-for-field-xdata.patch
new file mode 100644
index 000000000000..9397c07075f1
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/fix-return-value-for-field-xdata.patch
@@ -0,0 +1,16 @@
+diff --git a/programs/dump_objects.in.c b/programs/dump_objects.in.c
+index 1e0b684..4ea9de8 100644
+--- a/programs/dump_objects.in.c
++++ b/programs/dump_objects.in.c
+@@ -105,9 +105,9 @@
+       FIELD_HANDLE(name[vcount], code);\
+     }
+ 
+-#define HANDLE_VECTOR(name, sizefield, code) HANDLE_VECTOR_N(name, FIELD_VALUE(sizefield), code)
++#define FIELD_XDATA(name, size) return(1); // Not implemented
+ 
+-#define FIELD_XDATA(name, size) return;
++#define HANDLE_VECTOR(name, sizefield, code) HANDLE_VECTOR_N(name, FIELD_VALUE(sizefield), code)
+ 
+ #define REACTORS(hcode)\
+   for (vcount=0; vcount < obj->num_reactors; vcount++)\
diff --git a/pkgs/by-name/li/libdwg/include-missing.patch b/pkgs/by-name/li/libdwg/include-missing.patch
new file mode 100644
index 000000000000..3184d762f156
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/include-missing.patch
@@ -0,0 +1,36 @@
+diff --git a/src/decode_r2000.c b/src/decode_r2000.c
+index bb6afd5..4e67658 100644
+--- a/src/decode_r2000.c
++++ b/src/decode_r2000.c
+@@ -32,6 +32,7 @@
+ #include "decode_r2000.h"
+ #include "variables.h"
+ #include "logging.h"
++#include "object.h"
+ 
+ extern Dwg_Header_Section header;
+ 
+diff --git a/src/decode_r2004.c b/src/decode_r2004.c
+index c7407de..7174495 100644
+--- a/src/decode_r2004.c
++++ b/src/decode_r2004.c
+@@ -33,6 +33,7 @@
+ #include "decode_r2004.h"
+ #include "variables.h"
+ #include "logging.h"
++#include "object.h"
+ 
+ extern Dwg_Header_Section header;
+ 
+diff --git a/src/dwg.c b/src/dwg.c
+index 47f150b..81841a2 100644
+--- a/src/dwg.c
++++ b/src/dwg.c
+@@ -34,6 +34,7 @@
+ #include "decode.h"
+ #include "object.h"
+ #include "logging.h"
++#include "variables.h"
+ 
+ /** DWG version codes */
+ char version_codes[9][7] = {
diff --git a/pkgs/by-name/li/libdwg/make-dump-error-able.patch b/pkgs/by-name/li/libdwg/make-dump-error-able.patch
new file mode 100644
index 000000000000..b9dfcfa7ea0d
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/make-dump-error-able.patch
@@ -0,0 +1,37 @@
+diff --git a/programs/dump_objects.in.c b/programs/dump_objects.in.c
+index 2c7093c..1e0b684 100644
+--- a/programs/dump_objects.in.c
++++ b/programs/dump_objects.in.c
+@@ -156,7 +156,7 @@
+   dump_entity_handle (dat, obj);
+ 
+ #define DWG_ENTITY(token) \
+-void \
++int \
+ dump_##token (Bit_Chain *dat, Dwg_Object * obj)\
+ {\
+   char tmp[1024];\
+@@ -171,10 +171,11 @@ dump_##token (Bit_Chain *dat, Dwg_Object * obj)\
+     obj->handle.size,\
+     obj->handle.value);
+ 
+-#define DWG_ENTITY_END }
++#define DWG_ENTITY_END \
++  return 0;}
+ 
+ #define DWG_NONGRAPH(token) \
+-void \
++int \
+ dump_##token (Bit_Chain *dat, Dwg_Object * obj) \
+ { \
+   char tmp[1024];\
+@@ -188,7 +189,8 @@ dump_##token (Bit_Chain *dat, Dwg_Object * obj) \
+     obj->handle.size,\
+     obj->handle.value);
+ 
+-#define DWG_NONGRAPH_END }
++#define DWG_NONGRAPH_END \
++  return 0;}
+ 
+ int dump_retzero() {return (0);}
+ 
diff --git a/pkgs/by-name/li/libdwg/missing-ctype-include.patch b/pkgs/by-name/li/libdwg/missing-ctype-include.patch
new file mode 100644
index 000000000000..9d629226b629
--- /dev/null
+++ b/pkgs/by-name/li/libdwg/missing-ctype-include.patch
@@ -0,0 +1,12 @@
+diff --git a/programs/dwg-dxf.c b/programs/dwg-dxf.c
+index 9015df6..632f319 100644
+--- a/programs/dwg-dxf.c
++++ b/programs/dwg-dxf.c
+@@ -24,6 +24,7 @@
+ #include <stdint.h>
+ #include <string.h>
+ #include <math.h>
++#include <ctype.h>
+ #include "config.h"
+ 
+ #include "dwg.h"
diff --git a/pkgs/by-name/li/libdwg/package.nix b/pkgs/by-name/li/libdwg/package.nix
index 38b4492a8867..97fe2958807e 100644
--- a/pkgs/by-name/li/libdwg/package.nix
+++ b/pkgs/by-name/li/libdwg/package.nix
@@ -14,6 +14,17 @@ stdenv.mkDerivation rec {
     sha256 = "0l8ks1x70mkna1q7mzy1fxplinz141bd24qhrm1zkdil74mcsryc";
   };
 
+  patches = [
+    ./include-missing.patch
+    ./add-missing-function-declaration.patch
+    ./fix-error-return-value.patch
+    ./fix-incorrect-macro-definition.patch
+    ./make-dump-error-able.patch
+    ./fix-return-value-for-field-xdata.patch
+    ./define-dump-entity-handle.patch
+    ./missing-ctype-include.patch
+  ];
+
   nativeBuildInputs = [ indent ];
 
   hardeningDisable = [ "format" ];
