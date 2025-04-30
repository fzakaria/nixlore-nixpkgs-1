From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpisp: init at 1.2.1
Date: Wed, 30 Apr 2025 16:57:23 +0000
Message-ID: <403108.patch.191a7e87f471@nixpkgs.nixlore.dev>
In-Reply-To: <403108@nixpkgs.nixlore.dev>
References: <403108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403108/commits/191a7e87f471356ca29992fe6437a04356f5672d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted by libcamera.  Seems easier to just package it than disable it
in libcamera, as that would require copying the list of which
pipelines to enable on which architectures into Nixpkgs.
---
 pkgs/by-name/li/libpisp/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/libpisp/package.nix

diff --git a/pkgs/by-name/li/libpisp/package.nix b/pkgs/by-name/li/libpisp/package.nix
new file mode 100644
index 000000000000..2a9dd59d2d46
--- /dev/null
+++ b/pkgs/by-name/li/libpisp/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  boost,
+  nlohmann_json,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libpisp";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "libpisp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YshU7G5Rov67CVwFbf5ENp2j5ptAvkVrlMu85KmnEpk=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+  buildInputs = [
+    boost
+    nlohmann_json
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/raspberrypi/libpisp";
+    description = "A helper library to generate run-time configuration for the Raspberry Pi ISP (PiSP), consisting of the Frontend and Backend hardware components.";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+  };
+})
