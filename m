From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541pp: init at 0.15.0
Date: Sun, 10 Nov 2024 00:00:37 +0000
Message-ID: <354879.patch.e79dda5d893f@nixpkgs.nixlore.dev>
In-Reply-To: <354879@nixpkgs.nixlore.dev>
References: <354879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354879/commits/e79dda5d893f8abca1f0e368a0f919a4a08b186f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open62541pp/package.nix | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/op/open62541pp/package.nix

diff --git a/pkgs/by-name/op/open62541pp/package.nix b/pkgs/by-name/op/open62541pp/package.nix
new file mode 100644
index 000000000000..4d8e946cac70
--- /dev/null
+++ b/pkgs/by-name/op/open62541pp/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  open62541,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open62541pp";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "open62541pp";
+    repo = "open62541pp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6HQ8j23+xqJCOwCRK1GgNAoz/wXUBqdulfeQFFXSjEo=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "UAPP_INTERNAL_OPEN62541" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    open62541
+  ];
+
+  meta = {
+    description = "C++ wrapper of the open62541 OPC UA library";
+    homepage = "https://open62541pp.github.io/open62541pp";
+    changelog = "https://github.com/open62541pp/open62541pp/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+  };
+})
