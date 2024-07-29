From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclcurl: init at 7.22.0
Date: Mon, 29 Jul 2024 08:58:19 +0000
Message-ID: <330825.patch.22ac3df9ccbc@nixpkgs.nixlore.dev>
In-Reply-To: <330825@nixpkgs.nixlore.dev>
References: <330825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330825/commits/22ac3df9ccbc721a6752b5e13f993a8f20c48fca
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclcurl/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tc/tclcurl/package.nix

diff --git a/pkgs/by-name/tc/tclcurl/package.nix b/pkgs/by-name/tc/tclcurl/package.nix
new file mode 100644
index 000000000000..48cd26a7d717
--- /dev/null
+++ b/pkgs/by-name/tc/tclcurl/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  tcl,
+  fetchFromGitHub,
+  curl,
+}:
+
+tcl.mkTclDerivation rec {
+  pname = "tclcurl";
+  version = "7.22.0";
+
+  src = fetchFromGitHub {
+    owner = "flightaware";
+    repo = "tclcurl-fa";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-FQSzujHuP7vGJ51sdXh+31gRKqn98dV1kIqMKSoVB0M=";
+  };
+
+  buildInputs = [ curl ];
+
+  # Uses curl-config
+  strictDeps = false;
+
+  makeFlags = [ "LDFLAGS=-lcurl" ];
+
+  meta = {
+    description = "Curl support in Tcl";
+    homepage = "https://github.com/flightaware/tclcurl-fa";
+    changelog = "https://github.com/flightaware/tclcurl-fa/blob/master/ChangeLog.txt";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
