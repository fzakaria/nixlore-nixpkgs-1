From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libtrace: init at 4.0.28-1
Date: Fri, 06 Jun 2025 16:47:35 +0000
Message-ID: <414553.patch.b139e8d93333@nixpkgs.nixlore.dev>
In-Reply-To: <414553@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553/commits/b139e8d9333304fd4ca23295ccbb2c096e20946f
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtrace/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libtrace/package.nix

diff --git a/pkgs/by-name/li/libtrace/package.nix b/pkgs/by-name/li/libtrace/package.nix
new file mode 100644
index 000000000000..700f98edf0f7
--- /dev/null
+++ b/pkgs/by-name/li/libtrace/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  bison,
+  flex,
+  zlib,
+  bzip2,
+  xz,
+  libpcap,
+  wandio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtrace";
+  version = "4.0.28-1";
+
+  src = fetchFromGitHub {
+    owner = "LibtraceTeam";
+    repo = "libtrace";
+    tag = finalAttrs.version;
+    hash = "sha256-impZrZOOORsQaUz04pkCXGxJkXGaCBcJD390hm74peA=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    bison
+    flex
+  ];
+  buildInputs = [
+    zlib
+    bzip2
+    xz
+    libpcap
+    wandio
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9.-]+)$" ]; };
+
+  meta = {
+    description = "C Library for working with network packet traces";
+    homepage = "https://github.com/LibtraceTeam/libtrace";
+    changelog = "https://github.com/LibtraceTeam/libtrace/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = lib.platforms.unix;
+  };
+})
