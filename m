From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qmqtt: init at 1.0.3
Date: Tue, 23 Apr 2024 16:28:04 +0000
Message-ID: <306321.patch.0d669f4f6f17@nixpkgs.nixlore.dev>
In-Reply-To: <306321@nixpkgs.nixlore.dev>
References: <306321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306321/commits/0d669f4f6f17f84ac2bb983fef54cc1af8041223
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmqtt/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/qm/qmqtt/package.nix

diff --git a/pkgs/by-name/qm/qmqtt/package.nix b/pkgs/by-name/qm/qmqtt/package.nix
new file mode 100644
index 000000000000..6ccf272f61e2
--- /dev/null
+++ b/pkgs/by-name/qm/qmqtt/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qmqtt";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "emqx";
+    repo = "qmqtt";
+    rev = "v${version}";
+    hash = "sha256-JLGwEF5e/IKzPzCQBzB710REGWbc/MW+r5AHmyYUkUI=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  meta = with lib; {
+    description = "MQTT client for Qt";
+    homepage = "https://github.com/emqx/qmqtt";
+    license = licenses.epl10;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
