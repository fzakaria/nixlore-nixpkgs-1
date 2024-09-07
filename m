From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] iucode-tool: Move package file into by-name structure
Date: Sat, 07 Sep 2024 20:53:57 +0000
Message-ID: <340379.patch.e6a1365caed2@nixpkgs.nixlore.dev>
In-Reply-To: <340379@nixpkgs.nixlore.dev>
References: <340379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340379/commits/e6a1365caed297c2d497c04345afddf06d2ced5b
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/iu/iucode-tool/package.nix       | 46 +++++++++++++++++++
 .../linux/microcode/iucode-tool.nix           | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/iu/iucode-tool/package.nix
 delete mode 100644 pkgs/os-specific/linux/microcode/iucode-tool.nix

diff --git a/pkgs/by-name/iu/iucode-tool/package.nix b/pkgs/by-name/iu/iucode-tool/package.nix
new file mode 100644
index 000000000000..bfb53c2bf147
--- /dev/null
+++ b/pkgs/by-name/iu/iucode-tool/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  fetchpatch,
+  argp-standalone,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "iucode-tool";
+  version = "2.3.1";
+
+  src = fetchFromGitLab {
+    owner = "iucode-tool";
+    repo = "iucode-tool";
+    rev = "v${version}";
+    sha256 = "04dlisw87dd3q3hhmkqc5dd58cp22fzx3rzah7pvcyij135yjc3a";
+  };
+
+  patches = [
+    # build fix for musl libc, pending upstream review
+    # https://gitlab.com/iucode-tool/iucode-tool/-/merge_requests/4
+    (fetchpatch {
+      url = "https://gitlab.com/iucode-tool/iucode-tool/-/commit/fda4aaa4727601dbe817fac001f234c19420351a.patch";
+      hash = "sha256-BxYrXALpZFyJtFrgU5jFmzd1dIMPmpNgvYArgkwGt/w=";
+    })
+  ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = lib.optional stdenv.hostPlatform.isMusl argp-standalone;
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Intel® 64 and IA-32 processor microcode tool";
+    mainProgram = "iucode_tool";
+    homepage = "https://gitlab.com/iucode-tool/iucode-tool";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+  };
+}
diff --git a/pkgs/os-specific/linux/microcode/iucode-tool.nix b/pkgs/os-specific/linux/microcode/iucode-tool.nix
deleted file mode 100644
index bfb53c2bf147..000000000000
--- a/pkgs/os-specific/linux/microcode/iucode-tool.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  autoreconfHook,
-  fetchpatch,
-  argp-standalone,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "iucode-tool";
-  version = "2.3.1";
-
-  src = fetchFromGitLab {
-    owner = "iucode-tool";
-    repo = "iucode-tool";
-    rev = "v${version}";
-    sha256 = "04dlisw87dd3q3hhmkqc5dd58cp22fzx3rzah7pvcyij135yjc3a";
-  };
-
-  patches = [
-    # build fix for musl libc, pending upstream review
-    # https://gitlab.com/iucode-tool/iucode-tool/-/merge_requests/4
-    (fetchpatch {
-      url = "https://gitlab.com/iucode-tool/iucode-tool/-/commit/fda4aaa4727601dbe817fac001f234c19420351a.patch";
-      hash = "sha256-BxYrXALpZFyJtFrgU5jFmzd1dIMPmpNgvYArgkwGt/w=";
-    })
-  ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = lib.optional stdenv.hostPlatform.isMusl argp-standalone;
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Intel® 64 and IA-32 processor microcode tool";
-    mainProgram = "iucode_tool";
-    homepage = "https://gitlab.com/iucode-tool/iucode-tool";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da62add58128..093a38207b76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25995,8 +25995,6 @@ with pkgs;
 
   mlxbf-bootimages = callPackage ../misc/mlxbf-bootimages { };
 
-  iucode-tool = callPackage ../os-specific/linux/microcode/iucode-tool.nix { };
-
   inherit (callPackages ../os-specific/linux/apparmor { })
     libapparmor apparmor-utils apparmor-bin-utils apparmor-parser apparmor-pam
     apparmor-profiles apparmor-kernel-patches apparmorRulesFromClosure;
