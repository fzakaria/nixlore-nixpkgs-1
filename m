From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] objfw: init at 1.1.7
Date: Tue, 15 Oct 2024 10:35:07 +0000
Message-ID: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
In-Reply-To: <348756@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756/commits/31e169d2be96fa64a2e05c359519e8ce8ac839e5
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ob/objfw/package.nix

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
new file mode 100644
index 000000000000..976c2c3990c4
--- /dev/null
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -0,0 +1,43 @@
+{
+  autoconf,
+  autogen,
+  automake,
+  clang,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "objfw";
+  version = "1.1.7";
+
+  src = fetchFromGitHub {
+    owner = "ObjFW";
+    repo = "ObjFW";
+    rev = "refs/tags/1.1.7-release";
+    hash = "sha256-0ylG/2ZSO3b8zdh6W9QJH5OJW9V344CCik1DduV5mhI=";
+  };
+
+  nativeBuildInputs = [
+    clang
+    automake
+    autogen
+    autoconf
+  ];
+
+  preConfigure = "./autogen.sh";
+  configureFlags = [
+    "--without-tls"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "A portable framework for the Objective-C language";
+    homepage = "https://github.com/ObjFW/ObjFW";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.steeleduncan ];
+    platforms = lib.platforms.linux;
+  };
+})
