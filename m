From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oprofile: fix build with gcc14
Date: Mon, 24 Mar 2025 22:37:11 +0000
Message-ID: <392898.patch.aa1a1e0fb707@nixpkgs.nixlore.dev>
In-Reply-To: <392898@nixpkgs.nixlore.dev>
References: <392898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392898/commits/aa1a1e0fb707422b909aa539238d804c371cd3ce
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch similar to upstream commit
https://sourceforge.net/p/oprofile/oprofile/ci/b0acf9f0c0aac93bf6f3e196d7a52c9632ff4475
patch from commit does not work as is because tarball used for build
has `configure` inside and changes to `configure.ac` do not affect it
---
 .../development/tools/profiling/oprofile/default.nix |  6 ++++++
 .../fix-autoconf-detection-of-perf_events.patch      | 12 ++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch

diff --git a/pkgs/development/tools/profiling/oprofile/default.nix b/pkgs/development/tools/profiling/oprofile/default.nix
index b49f7a68420e..1c5f2080c70a 100644
--- a/pkgs/development/tools/profiling/oprofile/default.nix
+++ b/pkgs/development/tools/profiling/oprofile/default.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
     sha256 = "04m46ni0ryk4sqmzd6mahwzp7iwhwqzfbmfi42fki261sycnz83v";
   };
 
+  patches = [
+    # fix configurePhase with gcc14:
+    # https://sourceforge.net/p/oprofile/oprofile/ci/b0acf9f0c0aac93bf6f3e196d7a52c9632ff4475/
+    ./fix-autoconf-detection-of-perf_events.patch
+  ];
+
   postPatch = ''
     substituteInPlace opjitconv/opjitconv.c \
       --replace "/bin/rm" "${buildPackages.coreutils}/bin/rm" \
diff --git a/pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch b/pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch
new file mode 100644
index 000000000000..21cf540d0826
--- /dev/null
+++ b/pkgs/development/tools/profiling/oprofile/fix-autoconf-detection-of-perf_events.patch
@@ -0,0 +1,12 @@
+diff --git a/configure b/configure
+index cf36d5ea43..bb59613ef6 100755
+--- a/configure
++++ b/configure
+@@ -17215,6 +17215,7 @@
+ 		cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+ /* end confdefs.h.  */
+ #include <linux/perf_event.h>
++				#include <unistd.h>
+ 				#include <asm/unistd.h>
+ 				#include <sys/types.h>
+ 				#include <string.h>
