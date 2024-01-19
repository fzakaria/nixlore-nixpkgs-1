From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j4-dmenu-desktop: fix missing include <cstdint>
Date: Fri, 19 Jan 2024 18:00:07 +0000
Message-ID: <282109.patch.53e5d5f74df5@nixpkgs.nixlore.dev>
In-Reply-To: <282109@nixpkgs.nixlore.dev>
References: <282109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282109/commits/53e5d5f74df5ce06c0532d5efa178d7de53923e4
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/j4-dmenu-desktop/cstdint.patch | 12 ++++++++++++
 pkgs/applications/misc/j4-dmenu-desktop/default.nix  |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/applications/misc/j4-dmenu-desktop/cstdint.patch

diff --git a/pkgs/applications/misc/j4-dmenu-desktop/cstdint.patch b/pkgs/applications/misc/j4-dmenu-desktop/cstdint.patch
new file mode 100644
index 000000000000..606cf0106cc7
--- /dev/null
+++ b/pkgs/applications/misc/j4-dmenu-desktop/cstdint.patch
@@ -0,0 +1,12 @@
+diff --git a/src/Application.hh b/src/Application.hh
+index d4118ec..e969eca 100644
+--- a/src/Application.hh
++++ b/src/Application.hh
+@@ -19,6 +19,7 @@
+ #define APPLICATION_DEF
+ 
+ #include <algorithm>
++#include <cstdint>
+ #include <string.h>
+ #include <unistd.h>
+ 
diff --git a/pkgs/applications/misc/j4-dmenu-desktop/default.nix b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
index eca79c6521c0..13c75685fa69 100644
--- a/pkgs/applications/misc/j4-dmenu-desktop/default.nix
+++ b/pkgs/applications/misc/j4-dmenu-desktop/default.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "1gxpgifzy0hnpd0ymw3r32amzr32z3bgb90ldjzl438p6h1q0i26";
   };
 
+  patches = [
+    ./cstdint.patch
+  ];
+
   postPatch = ''
     sed -e 's,dmenu -i,${dmenu}/bin/dmenu -i,g' -i ./src/Main.hh
   '';
