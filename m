From: "JohnMolotov" <johnmolotov@cryptolab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qsp: init
Date: Sun, 08 Dec 2024 09:06:05 +0000
Message-ID: <363124.patch.26f122232ddd@nixpkgs.nixlore.dev>
In-Reply-To: <363124@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124/commits/26f122232dddf67571e97efaffdab3048e2a4845
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/qs/qsp/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/qs/qsp/package.nix

diff --git a/pkgs/by-name/qs/qsp/package.nix b/pkgs/by-name/qs/qsp/package.nix
new file mode 100644
index 000000000000..e8f9e2456b5a
--- /dev/null
+++ b/pkgs/by-name/qs/qsp/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  oniguruma,
+}:
+stdenv.mkDerivation {
+  name = "qsp";
+  version = "0-unstable-2024-11-27";
+  src = fetchFromGitHub {
+    owner = "QSPFoundation";
+    repo = "qsp";
+    rev = "f6ede7f8756e49604de056fcbdfe99fa4abd4812";
+    hash = "sha256-MoNam2IFnLpk02tKp+lkl4l+mBiaWNPhFc3/n4zUHcw=";
+  };
+  buildInputs = [ oniguruma ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  cmakeFlags = [ (lib.cmakeBool "USE_INSTALLED_ONIGURUMA" true) ];
+  meta = {
+    description = "QuestSoft game engine";
+    homepage = "https://qsp.org/";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.JohnMolotov ];
+  };
+}
