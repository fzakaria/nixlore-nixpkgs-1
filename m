From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xen-guest-agent: move to by-name
Date: Sun, 04 Aug 2024 17:55:10 +0000
Message-ID: <332306.patch.836907c45e45@nixpkgs.nixlore.dev>
In-Reply-To: <332306@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306/commits/836907c45e454913f4f3d369208eaab7b7981600
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen-guest-agent/package.nix   | 40 +++++++++++++++++++
 .../xen-guest-agent/default.nix               | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/xe/xen-guest-agent/package.nix
 delete mode 100644 pkgs/tools/virtualization/xen-guest-agent/default.nix

diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
new file mode 100644
index 000000000000..1b9f637bf61a
--- /dev/null
+++ b/pkgs/by-name/xe/xen-guest-agent/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  llvmPackages,
+  xen-slim,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "xen-guest-agent";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "xen-project";
+    repo = pname;
+    rev = version;
+    hash = "sha256-Csio24ofj+p0j/R0av/28P/KCNXhmcF+r8xGJEfoHjQ=";
+  };
+
+  cargoHash = "sha256-XWDDzSu88zCIwMuvkFjCb98DzXHvW2IP9u3EbpAMIgw=";
+
+  env = {
+    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+    BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${xen-slim.dev}/include";
+    RUSTFLAGS = "-L ${xen-slim.out}/lib";
+  };
+
+  nativeBuildInputs = [llvmPackages.clang xen-slim.out];
+
+  postFixup = ''
+    patchelf $out/bin/xen-guest-agent --add-rpath ${xen-slim.out}/lib
+  '';
+
+  meta = with lib; {
+    description = "Xen agent running in Linux/BSDs (POSIX) VMs";
+    homepage = "https://gitlab.com/xen-project/xen-guest-agent";
+    license = licenses.agpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [matdibu];
+  };
+}
diff --git a/pkgs/tools/virtualization/xen-guest-agent/default.nix b/pkgs/tools/virtualization/xen-guest-agent/default.nix
deleted file mode 100644
index 1b9f637bf61a..000000000000
--- a/pkgs/tools/virtualization/xen-guest-agent/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  rustPlatform,
-  llvmPackages,
-  xen-slim,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "xen-guest-agent";
-  version = "0.3.0";
-
-  src = fetchFromGitLab {
-    owner = "xen-project";
-    repo = pname;
-    rev = version;
-    hash = "sha256-Csio24ofj+p0j/R0av/28P/KCNXhmcF+r8xGJEfoHjQ=";
-  };
-
-  cargoHash = "sha256-XWDDzSu88zCIwMuvkFjCb98DzXHvW2IP9u3EbpAMIgw=";
-
-  env = {
-    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
-    BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${xen-slim.dev}/include";
-    RUSTFLAGS = "-L ${xen-slim.out}/lib";
-  };
-
-  nativeBuildInputs = [llvmPackages.clang xen-slim.out];
-
-  postFixup = ''
-    patchelf $out/bin/xen-guest-agent --add-rpath ${xen-slim.out}/lib
-  '';
-
-  meta = with lib; {
-    description = "Xen agent running in Linux/BSDs (POSIX) VMs";
-    homepage = "https://gitlab.com/xen-project/xen-guest-agent";
-    license = licenses.agpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [matdibu];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c2d43976886..6abe6e4b3ecd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14339,8 +14339,6 @@ with pkgs;
 
   xe-guest-utilities = callPackage ../tools/virtualization/xe-guest-utilities { };
 
-  xen-guest-agent = callPackage ../tools/virtualization/xen-guest-agent { };
-
   xflux = callPackage ../tools/misc/xflux { };
   xflux-gui = python3Packages.callPackage ../tools/misc/xflux/gui.nix { };
 
