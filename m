From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stem: init at 1.8.2
Date: Sun, 31 Mar 2024 22:21:18 +0000
Message-ID: <300570.patch.6c73fbb9a2c6@nixpkgs.nixlore.dev>
In-Reply-To: <300570@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570/commits/6c73fbb9a2c6da56aff7ca6c34f33b98aa94645f
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stem/default.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/stem/default.nix

diff --git a/pkgs/development/tools/stem/default.nix b/pkgs/development/tools/stem/default.nix
new file mode 100644
index 000000000000..8744521ccef8
--- /dev/null
+++ b/pkgs/development/tools/stem/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchurl
+, python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "stem";
+  version = "1.8.2";
+
+  src = fetchurl {
+    url = "https://gitlab.torproject.org/tpo/network-health/stem/-/archive/1.8.2/stem-1.8.2.tar.gz";
+    hash = "sha256-RuHyrFZLDdjw2IwQjX9F5cFqQ2vYuG0W/tlcMnskd1k=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [ setuptools ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Stem is a Python controller library for Tor";
+    homepage = "https://stem.torproject.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ tochiaha ];
+    mainProgram = "tor-prompt";
+  };
+}
