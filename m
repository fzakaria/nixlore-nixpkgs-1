From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powermode-indicator: init at unstable-2024-07-13
Date: Sun, 15 Sep 2024 14:24:31 +0000
Message-ID: <342080.patch.6bc64ac03ad0@nixpkgs.nixlore.dev>
In-Reply-To: <342080@nixpkgs.nixlore.dev>
References: <342080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342080/commits/6bc64ac03ad09dd388e5b1dc27fa20c6398c3c97
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/powermode-indicator/package.nix        | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/po/powermode-indicator/package.nix

diff --git a/pkgs/by-name/po/powermode-indicator/package.nix b/pkgs/by-name/po/powermode-indicator/package.nix
new file mode 100644
index 000000000000..b4d5781b5535
--- /dev/null
+++ b/pkgs/by-name/po/powermode-indicator/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtkmm3,
+  glibmm,
+  libappindicator,
+}:
+stdenv.mkDerivation {
+  pname = "powermode-indicator";
+  version = "0-unstable-2024-07-13";
+
+  src = fetchFromGitHub {
+    owner = "PiyushXCoder";
+    repo = "powermode-indicator";
+    rev = "0a67f63290b087f1eeff2c6c6869c2122ac78e6f";
+    hash = "sha256-qqV99s+uNYCUx/xGY3gQL38eG9siuKTRT0bA2UoN6Sk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libappindicator
+    gtkmm3
+    glibmm
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/PiyushXCoder/powermode-indicator";
+    description = "Tray tool for power profiles management";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.aacebedo ];
+    mainProgram = "powermode-indicator";
+  };
+}
