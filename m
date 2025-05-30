From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/74] earcut-hpp: init at 0-unstable-2025-09-18
Date: Fri, 30 May 2025 06:59:49 +0000
Message-ID: <412266.patch.9bb0bbdba0e4@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/9bb0bbdba0e4cdf74738bfffa0f4e965722fa4cd
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone package for mapbox/earcut.hpp, a header-only polygon
triangulation library. The real earcut_hpp target is a plain
INTERFACE library (nothing to compile), so building "all" is skipped
entirely (dontBuild) to avoid pulling in upstream's unconditionally
defined test/bench/viz helper libraries; only the configure-produced
export files are needed for install.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ea/earcut-hpp/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ea/earcut-hpp/package.nix

diff --git a/pkgs/by-name/ea/earcut-hpp/package.nix b/pkgs/by-name/ea/earcut-hpp/package.nix
new file mode 100644
index 000000000000..59ca84aedc6b
--- /dev/null
+++ b/pkgs/by-name/ea/earcut-hpp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "earcut-hpp";
+  version = "0-unstable-2025-09-18";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "mapbox";
+    repo = "earcut.hpp";
+    rev = "f36ced7e50254738c4e5af1a239f5fb7b1094007";
+    hash = "sha256-hsi4pvgCf9qg70QNYFHh8NO58Wclf15sXv227IoA8vg=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "EARCUT_BUILD_TESTS" false)
+    (lib.cmakeBool "EARCUT_BUILD_BENCH" false)
+    (lib.cmakeBool "EARCUT_BUILD_VIZ" false)
+  ];
+
+  # Upstream's own CMakeLists.txt leaves its test/bench/viz helper libraries
+  # (fixtures/comparison/libtess2) unconditionally defined even with the
+  # above options off, which would otherwise pull them (and libtess2's own
+  # sources) into the default "all" target. The real earcut_hpp target is a
+  # plain INTERFACE library - nothing to compile - so skip building "all"
+  # entirely; install (which only needs the configure step to have produced
+  # the export files) is all that's needed.
+  dontBuild = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Fast, header-only polygon triangulation library";
+    homepage = "https://github.com/mapbox/earcut.hpp";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
