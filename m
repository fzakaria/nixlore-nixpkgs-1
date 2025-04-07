From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] libnoise: init at 0-unstable-2024-09-01
Date: Mon, 07 Apr 2025 23:38:04 +0000
Message-ID: <396943.patch.9d305b2dce67@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/9d305b2dce67f5bb8f6a27fb1e376c07ddf8ad80
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ed5ef36b99a169c1c0a138090217a9973f9be36)
---
 pkgs/by-name/li/libnoise/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/li/libnoise/package.nix

diff --git a/pkgs/by-name/li/libnoise/package.nix b/pkgs/by-name/li/libnoise/package.nix
new file mode 100644
index 000000000000..c71de90dabb1
--- /dev/null
+++ b/pkgs/by-name/li/libnoise/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libnoise";
+  version = "0-unstable-2024-09-01";
+
+  src = fetchFromGitHub {
+    owner = "qknight";
+    repo = "libnoise";
+    rev = "9ce0737b55812f7de907e86dc633724524e3a8e8";
+    hash = "sha256-coazd4yedH69b+TOSTFV1CEzN0ezjoGyOaYR9QBhp2E=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+  ];
+
+  meta = {
+    description = "Portable, open-source, coherent noise-generating library for C++";
+    homepage = "https://github.com/qknight/libnoise";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+})
