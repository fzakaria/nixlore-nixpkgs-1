From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-heuristic-gc: init at 0.6.0
Date: Mon, 03 Mar 2025 23:02:23 +0000
Message-ID: <386861.patch.fb280d10feac@nixpkgs.nixlore.dev>
In-Reply-To: <386861@nixpkgs.nixlore.dev>
References: <386861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386861/commits/fb280d10feacd6846e896aff224c90cd52258c4d
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #386184.
---
 pkgs/by-name/ni/nix-heuristic-gc/package.nix | 53 ++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-heuristic-gc/package.nix

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
new file mode 100644
index 000000000000..2b16269ad9eb
--- /dev/null
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -0,0 +1,53 @@
+# Heavily based on
+# https://github.com/risicle/nix-heuristic-gc/blob/0.6.0/default.nix
+{
+  lib,
+  fetchFromGitHub,
+  nix,
+  boost,
+  python3Packages,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "nix-heuristic-gc";
+  version = "0.6.0";
+  src = fetchFromGitHub {
+    owner = "risicle";
+    repo = "nix-heuristic-gc";
+    tag = "v${version}";
+    hash = "sha256-lph+rm8qXoA6h2dJTYeuj9HJAx6PnKZSdsKBElbBUbY=";
+  };
+
+  # NIX_SYSTEM suggested at
+  # https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692433531
+  NIX_SYSTEM = nix.stdenv.hostPlatform.system;
+  NIX_CFLAGS_COMPILE = [ "-I${lib.getDev nix}/include/nix" ];
+
+  buildInputs = [
+    boost
+    nix
+    python3Packages.pybind11
+    python3Packages.setuptools
+  ];
+  propagatedBuildInputs = [
+    python3Packages.humanfriendly
+    python3Packages.rustworkx
+  ];
+  checkInputs = [ python3Packages.pytestCheckHook ];
+
+  preCheck = "mv nix_heuristic_gc .nix_heuristic_gc";
+
+  meta = {
+    mainProgram = "nix-heuristic-gc";
+    description = "Discerning garbage collection for Nix";
+    longDescription = ''
+      A more discerning cousin of `nix-collect-garbage`, mostly intended as a
+      testbed to allow experimentation with more advanced selection processes.
+    '';
+    homepage = "https://github.com/risicle/nix-heuristic-gc";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      ris
+      me-and
+    ];
+  };
+}
