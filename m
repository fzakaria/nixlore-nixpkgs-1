From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndctl: fix musl build
Date: Sat, 29 Mar 2025 23:05:22 +0000
Message-ID: <394459.patch.d917696ea5fb@nixpkgs.nixlore.dev>
In-Reply-To: <394459@nixpkgs.nixlore.dev>
References: <394459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394459/commits/d917696ea5fb86639ce8e8ec706f2ccd3278362e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically this patch will leak the first argument passed to daxctl.
Since it is a short-running CLI tool it doesn't matter much.
---
 pkgs/by-name/li/libndctl/musl-compat.patch | 22 ++++++++++++++++++++++
 pkgs/by-name/li/libndctl/package.nix       |  7 +++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libndctl/musl-compat.patch

diff --git a/pkgs/by-name/li/libndctl/musl-compat.patch b/pkgs/by-name/li/libndctl/musl-compat.patch
new file mode 100644
index 000000000000..4173363b18b6
--- /dev/null
+++ b/pkgs/by-name/li/libndctl/musl-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/daxctl/device.c b/daxctl/device.c
+index e3993b1..0b2f20d 100644
+--- a/daxctl/device.c
++++ b/daxctl/device.c
+@@ -23,6 +23,8 @@
+ #include "filter.h"
+ #include "json.h"
+ 
++#include <libgen.h>
++
+ static struct {
+ 	const char *dev;
+ 	const char *mode;
+@@ -366,7 +368,7 @@ static const char *parse_device_options(int argc, const char **argv,
+ 
+ 	argc = parse_options(argc, argv, options, u, 0);
+ 	if (argc > 0)
+-		device = basename(argv[0]);
++		device = basename(strdup(argv[0]));
+ 
+ 	/* Handle action-agnostic non-option arguments */
+ 	if (argc == 0 &&
diff --git a/pkgs/by-name/li/libndctl/package.nix b/pkgs/by-name/li/libndctl/package.nix
index d2ccec80a570..61d0704897b9 100644
--- a/pkgs/by-name/li/libndctl/package.nix
+++ b/pkgs/by-name/li/libndctl/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-gG1Rz5AtDLzikGFr8A3l25ypd+VoLw2oWjszy9ogDLk=";
   };
 
+  patches = lib.optionals (!stdenv.hostPlatform.isGnu) [
+    # Use POSIX basename on non-glib.
+    # Remove when https://github.com/pmem/ndctl/pull/263
+    # or equivalent fix is merged and released.
+    ./musl-compat.patch
+  ];
+
   outputs = [
     "out"
     "man"
