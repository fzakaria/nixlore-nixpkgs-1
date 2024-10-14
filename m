From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvlcpp: Init 0.1.0-unstable-2024-02-04
Date: Mon, 14 Oct 2024 16:13:42 +0000
Message-ID: <348562.patch.819cebc2b699@nixpkgs.nixlore.dev>
In-Reply-To: <348562@nixpkgs.nixlore.dev>
References: <348562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348562/commits/819cebc2b6992edfb1b287e63df7c7114bb17e7b
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvlcpp/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libvlcpp/package.nix

diff --git a/pkgs/by-name/li/libvlcpp/package.nix b/pkgs/by-name/li/libvlcpp/package.nix
new file mode 100644
index 000000000000..5aae8b619233
--- /dev/null
+++ b/pkgs/by-name/li/libvlcpp/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  libvlc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libvlcpp";
+  version = "0.1.0-unstable-2024-02-04";
+
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = "libvlcpp";
+    rev = "44c1f48e56a66c3f418175af1e1ef3fd1ab1b118";
+    hash = "sha256-nnS4DMz/2VciCrhOBGRb1+kDbxj+ZOnEtQmzs/TJ870=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  propagatedBuildInputs = [
+    libvlc
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Header-only C++ bindings for the libvlc crossplatform multimedia API";
+    homepage = "https://code.videolan.org/videolan/libvlcpp";
+    maintainers = with lib.maintainers; [ l33tname ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.lgpl21Only;
+  };
+})
