From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nanorpc: init at 1.1.0-unstable-2021-04-29
Date: Sat, 26 Apr 2025 13:10:34 +0000
Message-ID: <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/4d51025664ad32a9319cc735e6cec571c981ed85
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanorpc/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/na/nanorpc/package.nix

diff --git a/pkgs/by-name/na/nanorpc/package.nix b/pkgs/by-name/na/nanorpc/package.nix
new file mode 100644
index 000000000000..112cbc88c82b
--- /dev/null
+++ b/pkgs/by-name/na/nanorpc/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost186,
+  openssl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nanorpc";
+  version = "1.1.0-unstable-2021-04-29";
+
+  src = fetchFromGitHub {
+    owner = "luxonis";
+    repo = "nanorpc";
+    rev = "eb363c7004580d711f88ee1785d87ae6fc469220";
+    hash = "sha256-glCffr7JtY5H3NbiPPnYQB10CKfU58isPz498qgKhck=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_EXAMPLE" true)
+    (lib.cmakeBool "BUILD_TESTS" true)
+    (lib.cmakeBool "NANORPC_PURE_CORE" true) # Requires Boost 1.67
+    (lib.cmakeBool "NANORPC_WITH_SSL" false) # This option can't be enabled with NANORPC_PURE_CORE
+  ];
+
+  meta = {
+    description = "NanoRPC - Modern C++ RPC library";
+    homepage = "https://github.com/tdv/nanorpc";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
