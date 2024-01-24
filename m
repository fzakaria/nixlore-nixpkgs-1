From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsc: init at 1.3
Date: Wed, 24 Jan 2024 08:24:49 +0000
Message-ID: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
In-Reply-To: <283431@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431/commits/a64183fc085dc06c7d7c16e8d2a7227f80b8130c
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsc/package.nix | 34 +++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/gs/gsc/package.nix

diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
new file mode 100644
index 000000000000..87f8fdcc5623
--- /dev/null
+++ b/pkgs/by-name/gs/gsc/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gsc";
+  version = "1.3";
+
+  src = fetchgit {
+    url = "https://git.launchpad.net/gsc";
+    rev = "dc6a7bee9ef8bd0732e06e350239ee5fce6c49e9";
+    sha256 = "sha256-cub3XtdUWokNZmri5v7EkhwGrWfP0wxbRnJ337ldQnY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  preConfigure = "
+    substituteInPlace gsc.c --replace '/usr/share/GSC' \\
+      '${placeholder "out"}/share/GSC'
+  ";
+
+  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    homepage = "https://gsss.stsci.edu/Catalogs/Catalogs.htm";
+    description = "Hubble Guide Stars Catalog";
+    platforms = platforms.all;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ bzizou ];
+  };
+})
