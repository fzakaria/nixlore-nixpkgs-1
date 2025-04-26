From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mcap: init at 0.0.53
Date: Sat, 26 Apr 2025 13:10:33 +0000
Message-ID: <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/c24455d0b43d3dd2aa63a1fc0925974a596b3970
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcap/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcap/package.nix

diff --git a/pkgs/by-name/mc/mcap/package.nix b/pkgs/by-name/mc/mcap/package.nix
new file mode 100644
index 000000000000..7581bc45d880
--- /dev/null
+++ b/pkgs/by-name/mc/mcap/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zlib,
+  zstd,
+  lz4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mcap";
+  version = "0.0.53";
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    rev = "releases/mcap-cli/v${finalAttrs.version}";
+    hash = "sha256-1NJ50dgbizOSl0ZMoqmuQxHc7Ca5JgS1bJ7tREDaKIU=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "source/cpp";
+
+  # Skip the configure phase
+  dontConfigure = true;
+
+  # Skip the build phase entirely
+  dontBuild = true;
+
+  buildInputs = [
+    zlib
+    zstd
+    lz4
+  ];
+
+  installPhase = ''
+    mkdir -p $out/include/mcap
+    cp -r mcap/include/mcap/* $out/include/mcap
+  '';
+
+  meta = {
+    description = "C++ implementation of the MCAP file format";
+    homepage = "https://github.com/foxglove/mcap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.all;
+  };
+})
