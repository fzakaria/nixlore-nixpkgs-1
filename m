From: "Camilo Sampedro" <sampedro1903@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/qbittorrent-nox: add tests for qbittorrent-nox
Date: Tue, 09 Jan 2024 00:11:22 +0000
Message-ID: <279716.patch.0e29d0e7d263@nixpkgs.nixlore.dev>
In-Reply-To: <279716@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716/commits/0e29d0e7d2639c3f85b1ef7a530f2a339665fd08
X-GitHub-Login: camilosampedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qbittorrent-nox.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 nixos/tests/qbittorrent-nox.nix

diff --git a/nixos/tests/qbittorrent-nox.nix b/nixos/tests/qbittorrent-nox.nix
new file mode 100644
index 000000000000..4a7efc0c6849
--- /dev/null
+++ b/nixos/tests/qbittorrent-nox.nix
@@ -0,0 +1,29 @@
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "qbittorrent-nox";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ camilosampedro ];
+  };
+
+  nodes = {
+    simple = {
+      services.qbittorrent-nox = {
+        enable = true;
+        package = pkgs.qbittorrent-nox;
+        port = 8091;
+        web = {
+          enable = true;
+          openFirewall = true;
+        };
+      };
+    };
+
+  };
+
+  testScript = ''
+    start_all()
+
+    simple.wait_for_unit("qbittorrent-nox")
+    simple.wait_for_open_port(8091)
+    simple.wait_until_succeeds("curl --fail http://simple:8091")
+  '';
+})
