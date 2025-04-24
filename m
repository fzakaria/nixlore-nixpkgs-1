From: "Francisco Ayala Le Brun" <2482295+fayalalebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensta: init at 0-unstable-2025-04-24
Date: Thu, 24 Apr 2025 12:57:33 +0000
Message-ID: <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
In-Reply-To: <401446@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446/commits/505b0253a1de49d0bd16191b48e448d423ada39a
X-GitHub-Login: fayalalebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensta/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/op/opensta/package.nix

diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
new file mode 100644
index 000000000000..411c47811976
--- /dev/null
+++ b/pkgs/by-name/op/opensta/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  tcl,
+  swig,
+  bison,
+  flex,
+  cudd,
+  eigen,
+  libzip,
+}:
+
+stdenv.mkDerivation {
+  pname = "opensta";
+  version = "0-unstable-2025-04-24";
+
+  src = fetchFromGitHub {
+    owner = "parallaxsw";
+    repo = "OpenSTA";
+    rev = "eb8d39a7dd81b5ca2582ad9bbce0fb6e094b3e0f";
+    hash = "sha256-heOyVVqY6cQCiBI8IOQMTy0pSIF5C2/9CKe0S6Q77C4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    swig
+    tcl
+    bison
+    flex
+  ];
+
+  buildInputs = [
+    libzip
+    tcl
+    eigen
+    cudd
+    flex
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "A gate‑level static timing verifier";
+    homepage = "https://github.com/parallaxsw/OpenSTA";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.fayalalebrun ];
+    platforms = lib.platforms.unix;
+  };
+}
