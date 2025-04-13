From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traceshark: init at unstable-2025-04-13
Date: Sun, 13 Apr 2025 12:13:41 +0000
Message-ID: <398344.patch.d59527d27e4c@nixpkgs.nixlore.dev>
In-Reply-To: <398344@nixpkgs.nixlore.dev>
References: <398344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398344/commits/d59527d27e4c065e98e4ae5b6a376e51218b60d0
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest release ftbfs, so picked the latest commit instead
---
 pkgs/by-name/tr/traceshark/package.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/tr/traceshark/package.nix

diff --git a/pkgs/by-name/tr/traceshark/package.nix b/pkgs/by-name/tr/traceshark/package.nix
new file mode 100644
index 000000000000..de331e4dc7cd
--- /dev/null
+++ b/pkgs/by-name/tr/traceshark/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation {
+  pname = "traceshark";
+  version = "unstable-2025-04-13";
+
+  src = fetchFromGitHub {
+    owner = "cunctator";
+    repo = "traceshark";
+    rev = "d4c52bbafe9e3ae3c856a1f7922a75a4af95d88c";
+    sha256 = "sha256-qR4uBT2qURYuWrMVbVq2rBmuDrsRArvo/JW++NHS3l4=";
+  };
+
+  buildInputs = [ qt6Packages.qtbase ];
+  nativeBuildInputs = [
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qmake
+  ];
+  qmakeFlags = [ "CUSTOM_INSTALL_PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    description = "A tool for Linux kernel ftrace and perf events visualization";
+    homepage = "https://github.com/cunctator/traceshark";
+    license = licenses.gpl3;
+    mainProgram = "traceshark";
+    maintainers = with maintainers; [ jjjollyjim ];
+    platforms = platforms.linux;
+  };
+}
