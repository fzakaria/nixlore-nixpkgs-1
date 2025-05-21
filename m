From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages.yajl-tcl: init at 1.8.1
Date: Wed, 21 May 2025 12:25:16 +0000
Message-ID: <409398.patch.e64a089ac882@nixpkgs.nixlore.dev>
In-Reply-To: <409398@nixpkgs.nixlore.dev>
References: <409398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409398/commits/e64a089ac882c54ff75dd31aa69872c77153efb7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yajl-tcl/package.nix           | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix

diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
new file mode 100644
index 000000000000..8230d16119d3
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  mkTclDerivation,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  yajl,
+}:
+
+mkTclDerivation rec {
+  pname = "yajl-tcl";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "yajl-tcl";
+    tag = "v${version}";
+    hash = "sha256-MKm/cfZxPoxpsHuZf9qSXZXzdFbDb7IGeJgMHGh9bcE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    yajl
+  ];
+
+  meta = {
+    description = "Tcl bindings for Yet Another JSON Library";
+    homepage = "https://github.com/flightaware/yajl-tcl";
+    changelog = "https://github.com/flightaware/yajl-tcl/blob/${src.tag}/ChangeLog";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
