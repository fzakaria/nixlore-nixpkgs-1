From: "TheTaoOfSu" <TheTaoOfSu@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deutex: init at 5.2.3
Date: Fri, 23 May 2025 12:44:32 +0000
Message-ID: <410145.patch.13ccb03b0fba@nixpkgs.nixlore.dev>
In-Reply-To: <410145@nixpkgs.nixlore.dev>
References: <410145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410145/commits/13ccb03b0fbad8543181e9de9c50942901d0da27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35cfb482381fd4d296dd111899e080835eefad02)
---
 pkgs/by-name/de/deutex/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/de/deutex/package.nix

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
new file mode 100644
index 000000000000..339d1ec1eaaa
--- /dev/null
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  autoreconfHook,
+  fetchFromGitHub,
+  pkg-config,
+  libpng,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deutex";
+  version = "5.2.3";
+
+  src = fetchFromGitHub {
+    owner = "Doom-Utils";
+    repo = "deutex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wDAlwOtupkYv6y4fQPwL/PVOhh7wqORnjxV22kmON+U=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInput = [
+    libpng
+  ];
+
+  meta = {
+    description = "Command-line tool to create and modify WAD files for games built on the original Doom engine";
+    homepage = "https://github.com/Doom-Utils/deutex";
+    license = with lib.licenses; [
+      gpl2Plus
+      hpnd
+      lgpl21Plus
+    ];
+    maintainers = with lib.maintainers; [ thetaoofsu ];
+    mainProgram = "deutex";
+    platforms = lib.platforms.unix;
+  };
+})
