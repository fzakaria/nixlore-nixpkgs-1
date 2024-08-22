From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] pdf4tcl: init at 0.9.4
Date: Thu, 22 Aug 2024 10:51:19 +0000
Message-ID: <336519.patch.585c3e34efb3@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/585c3e34efb3256533e84ffcc97b65b2ecf5ab8d
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf4tcl/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdf4tcl/package.nix

diff --git a/pkgs/by-name/pd/pdf4tcl/package.nix b/pkgs/by-name/pd/pdf4tcl/package.nix
new file mode 100644
index 000000000000..94ba20ebd742
--- /dev/null
+++ b/pkgs/by-name/pd/pdf4tcl/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  tcl,
+  fetchzip,
+}:
+
+tcl.mkTclDerivation rec {
+  pname = "pdf4tcl";
+  version = "0.9.4";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/pdf4tcl/pdf4tcl${lib.replaceStrings [ "." ] [ "" ] version}.tar.gz";
+    hash = "sha256-lmSt0UQDfUef8S7zevAvvbeWB/vd6jLbKz7Y5A7xJm4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/pdf4tcl
+    cp -r * $out/lib/pdf4tcl/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tcl package for generating PDF files";
+    homepage = "https://pdf4tcl.sourceforge.net/";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
