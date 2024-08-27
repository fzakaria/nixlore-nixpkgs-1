From: "Edgar Vincent" <e-v@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] melodeon: init at 0.4.1
Date: Tue, 27 Aug 2024 20:02:42 +0000
Message-ID: <337782.patch.3cee65f2f0fc@nixpkgs.nixlore.dev>
In-Reply-To: <337782@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782/commits/3cee65f2f0fc792452cd54242607d9d9cf3c313c
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melodeon/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/me/melodeon/package.nix

diff --git a/pkgs/by-name/me/melodeon/package.nix b/pkgs/by-name/me/melodeon/package.nix
new file mode 100644
index 000000000000..b7df31cebf79
--- /dev/null
+++ b/pkgs/by-name/me/melodeon/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "melodeon";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "CDrummond";
+    repo = "melodeon";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-k74iJ3tmkMGUh4f538tjD7cv4ZXxm3x6M/d5HU25yPQ=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebengine
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  meta = {
+    description = "QWebEngine wrapper for MaterialSkin on Lyrion Music Server (formerly Logitech Media Server)";
+    mainProgram = "melodeon";
+    homepage = "https://github.com/CDrummond/melodeon";
+    changelog = "https://github.com/CDrummond/melodeon/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ edgar-vincent ];
+  };
+})
