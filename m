From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.tclcsv: init at 2.4.3
Date: Tue, 24 Dec 2024 11:40:52 +0000
Message-ID: <367887.patch.757e22cb180e@nixpkgs.nixlore.dev>
In-Reply-To: <367887@nixpkgs.nixlore.dev>
References: <367887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367887/commits/757e22cb180e659cafb7e7bc532e42294c84dd5d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tc/tclcsv/package.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix
new file mode 100644
index 000000000000..d6fd55c06ad5
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchzip,
+}:
+
+mkTclDerivation rec {
+  pname = "tclcsv";
+  version = "2.4.3";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/tclcsv/tclcsv${version}-src.tar.gz";
+    hash = "sha256-bNRMgIyUSy4TnOGq9FPCXr79NIkcRfy2SqO5/i+DC/w=";
+  };
+
+  meta = {
+    changelog = "https://tclcsv.magicsplat.com/#_version_history";
+    description = "Tcl extension for reading and writing CSV files";
+    downloadPage = "https://sourceforge.net/projects/tclcsv/files/";
+    homepage = "https://tclcsv.magicsplat.com/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
