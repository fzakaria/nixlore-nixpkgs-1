From: "April Schleck" <april@exclusivelyducks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dalphaball: init at 0-unstable-2023-06-15
Date: Wed, 09 Apr 2025 22:55:44 +0000
Message-ID: <397514.patch.1642cac9ec2d@nixpkgs.nixlore.dev>
In-Reply-To: <397514@nixpkgs.nixlore.dev>
References: <397514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397514/commits/1642cac9ec2d541d7e3e8cbf9b3f229c1096c1df
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DAlphaBall computes the surface area of unions of many small balls,
which is used by software for designing protein. For example
https://github.com/martinpacesa/BindCraft and
https://github.com/RosettaCommons/RFDesign both depend on it.
---
 pkgs/by-name/da/dalphaball/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/da/dalphaball/package.nix

diff --git a/pkgs/by-name/da/dalphaball/package.nix b/pkgs/by-name/da/dalphaball/package.nix
new file mode 100644
index 000000000000..5a1142f993e2
--- /dev/null
+++ b/pkgs/by-name/da/dalphaball/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  gmp,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dalphaball";
+  version = "0-unstable-2023-06-15";
+
+  src = fetchFromGitHub {
+    owner = "outpace-bio";
+    repo = "DAlphaBall";
+    rev = "7b9dc05fa2a40f7ea36c6d89973d150eaed459d9";
+    hash = "sha256-mUxEL9b67z/mG+0pcM5uQ/jPAfEUpJlXOXPmqDea+U4=";
+  };
+
+  sourceRoot = "${src.name}/src";
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gfortran
+  ];
+
+  buildInputs = [
+    gfortran.cc.lib
+    gmp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 DAlphaBall.gcc $out/bin/DAlphaBall
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Computes the surface area and volume of unions of many balls";
+    mainProgram = "DAlphaBall";
+    homepage = "https://github.com/outpace-bio/DAlphaBall";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ aschleck ];
+    platforms = lib.platforms.unix;
+  };
+}
