From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openbsd.boot-ctags: init
Date: Tue, 05 Nov 2024 23:41:03 +0000
Message-ID: <353935.patch.19a0c224840d@nixpkgs.nixlore.dev>
In-Reply-To: <353935@nixpkgs.nixlore.dev>
References: <353935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353935/commits/19a0c224840d09ba8ecbf6cdbb48b920b79c3e65
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 .../bsd/openbsd/pkgs/boot-ctags.nix           | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
new file mode 100644
index 000000000000..e4bf4607da47
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
@@ -0,0 +1,25 @@
+{
+  mkDerivation,
+  lib,
+  flex,
+  byacc,
+  compatHook,
+}:
+mkDerivation {
+  path = "usr.bin/ctags";
+
+  extraNativeBuildInputs = [
+    flex
+    byacc
+    compatHook
+  ];
+
+  buildPhase = ''
+    for f in *.l; do flex $f; done
+    for f in *.y; do yacc -H ''${f%.y}.h $f; done
+    for f in *.c; do $CC -I$TMP/include -DMAKE_BOOTSTRAP -c $f; done
+    $CC *.o -o ctags
+  '';
+
+  meta.platforms = lib.platforms.linux;
+}
