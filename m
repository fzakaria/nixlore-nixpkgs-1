From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.ruff: init at 2.4.2
Date: Tue, 26 Nov 2024 13:55:30 +0000
Message-ID: <359294.patch.7b0646110278@nixpkgs.nixlore.dev>
In-Reply-To: <359294@nixpkgs.nixlore.dev>
References: <359294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359294/commits/7b064611027841022fc04ecaad6b14a0b5980c5f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/ru/ruff/package.nix   | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/ru/ruff/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix b/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix
new file mode 100644
index 000000000000..62670a6d1169
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+  tcllib,
+}:
+
+mkTclDerivation rec {
+  pname = "ruff";
+  version = "2.4.2";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/magicsplat/ruff/ruff-${version}.tgz";
+    hash = "sha256-BeO0YtFDSg3e0ehdcpbojAw6WsInkiiHh01I0bYOkRY=";
+  };
+
+  dontBuild = true;
+
+  propagatedBuildInputs = [
+    tcllib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r . $out/lib/ruff
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Documentation generator for Tcl";
+    longDescription = ''
+      Ruff! (Runtime function formatter) is a documentation generation system
+      for programs written in the Tcl programming language. Ruff! uses runtime
+      introspection in conjunction with comment analysis to generate reference
+      manuals for Tcl programs.
+    '';
+    homepage = "https://ruff.magicsplat.com/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
