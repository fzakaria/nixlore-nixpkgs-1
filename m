From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ncbi-vdb: init at 3.1.1
Date: Wed, 10 Jul 2024 19:38:34 +0000
Message-ID: <326174.patch.ac4f160f787f@nixpkgs.nixlore.dev>
In-Reply-To: <326174@nixpkgs.nixlore.dev>
References: <326174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326174/commits/ac4f160f787f3f2ac32e44d229b0139e644ec225
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncbi-vdb/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/nc/ncbi-vdb/package.nix

diff --git a/pkgs/by-name/nc/ncbi-vdb/package.nix b/pkgs/by-name/nc/ncbi-vdb/package.nix
new file mode 100644
index 000000000000..64e981610cac
--- /dev/null
+++ b/pkgs/by-name/nc/ncbi-vdb/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  cmake,
+  doxygen,
+  flex,
+  graphviz,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ncbi-vdb";
+  version = "3.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ncbi";
+    repo = "ncbi-vdb";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-HBiheN8XfYYwmY5gw7j8qTczn6WZZNTzY2/fGtpgs/8=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    doxygen
+    flex
+    graphviz
+    python3
+  ];
+
+  meta = {
+    homepage = "https://github.com/ncbi/ncbi-vdb";
+    description = "Libraries for the INSDC Sequence Read Archives";
+    license = lib.licenses.ncbiPd;
+    maintainers = with lib.maintainers; [ t4ccer ];
+    platforms = lib.platforms.unix;
+  };
+})
