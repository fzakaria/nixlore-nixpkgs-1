From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdom: init at 0.9.4
Date: Sat, 03 Aug 2024 21:12:49 +0000
Message-ID: <332077.patch.658fff5fabf2@nixpkgs.nixlore.dev>
In-Reply-To: <332077@nixpkgs.nixlore.dev>
References: <332077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332077/commits/658fff5fabf2998fbcde8c022744a294d7299979
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdom/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/td/tdom/package.nix

diff --git a/pkgs/by-name/td/tdom/package.nix b/pkgs/by-name/td/tdom/package.nix
new file mode 100644
index 000000000000..3cd36bde2e03
--- /dev/null
+++ b/pkgs/by-name/td/tdom/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  tcl,
+  fetchzip,
+  expat,
+  gumbo,
+  pkg-config,
+}:
+
+tcl.mkTclDerivation rec {
+  pname = "tdom";
+  version = "0.9.4";
+
+  src = fetchzip {
+    url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
+    hash = "sha256-7RvHzb4ae1HbJGkXCd68B23q/zhEK6ysYOnT6yeTLU8=";
+  };
+
+  buildInputs = [
+    expat
+    gumbo
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  configureFlags = [
+    "--enable-html5"
+    "--with-expat=${lib.getDev expat}"
+  ];
+
+  doInstallCheck = true;
+  installCheckTarget = "test";
+
+  meta = {
+    description = "XML / DOM / XPath / XSLT / HTML / JSON implementation for Tcl";
+    homepage = "http://www.tdom.org";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
