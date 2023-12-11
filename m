From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/cgproxy: init
Date: Mon, 11 Dec 2023 07:36:10 +0000
Message-ID: <273492.patch.fb9a790747ce@nixpkgs.nixlore.dev>
In-Reply-To: <273492@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492/commits/fb9a790747ce781a927a14c98bcc84cbc1225b75
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/cgproxy.nix   | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/cgproxy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0322ec9dc551..ed7194ff92d1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -183,6 +183,7 @@ in {
   certmgr = handleTest ./certmgr.nix {};
   cfssl = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cfssl.nix {};
   cgit = handleTest ./cgit.nix {};
+  cgproxy = handleTest ./cgproxy.nix {};
   charliecloud = handleTest ./charliecloud.nix {};
   chromium = (handleTestOn ["aarch64-linux" "x86_64-linux"] ./chromium.nix {}).stable or {};
   chrony = handleTestOn ["aarch64-linux" "x86_64-linux"] ./chrony.nix {};
diff --git a/nixos/tests/cgproxy.nix b/nixos/tests/cgproxy.nix
new file mode 100644
index 000000000000..f54d8acddead
--- /dev/null
+++ b/nixos/tests/cgproxy.nix
@@ -0,0 +1,34 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+
+  name = "cgproxy";
+
+  meta = {
+    maintainers = with lib.maintainers; [ oluceps ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.cgproxy = {
+      enable = true;
+      settings = {
+        cgroup_noproxy = [ ];
+        cgroup_proxy = [ ];
+        enable_dns = true;
+        enable_gateway = false;
+        enable_ipv4 = true;
+        enable_ipv6 = true;
+        enable_tcp = true;
+        enable_udp = true;
+        fwmark = 39283;
+        port = 12345;
+        program_noproxy = [ ];
+        program_proxy = [ ];
+        table = 10007;
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("cgproxy.service")
+  '';
+
+})
