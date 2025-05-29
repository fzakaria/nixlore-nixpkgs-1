From: "Zachary Weiss" <20050953+zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsutils: init at 3.2.6-unstable-2018-01-17
Date: Thu, 29 May 2025 18:43:37 +0000
Message-ID: <412148.patch.385e21474011@nixpkgs.nixlore.dev>
In-Reply-To: <412148@nixpkgs.nixlore.dev>
References: <412148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412148/commits/385e21474011f7c996c5a319e45868b75a98a0c4
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfsutils/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/hf/hfsutils/package.nix

diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
new file mode 100644
index 000000000000..e737f3f91ae1
--- /dev/null
+++ b/pkgs/by-name/hf/hfsutils/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+stdenv.mkDerivation rec {
+  pname = "hfsutils";
+  version = "3.2.6-unstable-2018-01-17";
+
+  src = fetchFromGitHub {
+    owner = "JotaRandom";
+    repo = "hfsutils";
+    rev = "263327c7cd0e788282c949fbcb03791009c9943c";
+    hash = "sha256-P4VixeG4rMerXvBXHKcjqF2vbsJRsblYfLeMD5fNW74=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  # fix makefile trying to touch files in .stamp w/o dir created
+  preConfigure = ''
+    mkdir -p .stamp
+  '';
+
+  # ignore implicit strcmp declaration in hpwd.c's function hpwd_main
+  # patch source to include <string.h>?
+  NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+
+  meta = {
+    description = "Tools for reading and writing Macintosh HFS volumes";
+    homepage = "http://www.mars.org/home/rob/proj/hfs/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.unix;
+  };
+}
