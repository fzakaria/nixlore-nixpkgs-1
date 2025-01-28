From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] command-injection-tester: init at 0.0.2-unstable-2024-04-28
Date: Tue, 28 Jan 2025 05:59:27 +0000
Message-ID: <377489.patch.99fceb2e0a21@nixpkgs.nixlore.dev>
In-Reply-To: <377489@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489/commits/99fceb2e0a214d9b2dd85d7f4be4b83b97c862be
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/command-injection-tester/package.nix   | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/co/command-injection-tester/package.nix

diff --git a/pkgs/by-name/co/command-injection-tester/package.nix b/pkgs/by-name/co/command-injection-tester/package.nix
new file mode 100644
index 000000000000..3cefeabb7bba
--- /dev/null
+++ b/pkgs/by-name/co/command-injection-tester/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "command-injection-tester";
+  version = "0.0.2-unstable-2024-04-28";
+
+  src = fetchFromGitHub {
+    owner = "Email-Analysis-Toolkit";
+    repo = "command-injection-tester";
+    rev = "dbcf85f7fdb173028a8af461e2c0f8bfcac42b73";
+    hash = "sha256-g7FyyzpY4rJ9DHDamqUPq4gIUJE3ZUXfxP1ydmm9y+E=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  meta = {
+    description = "Test mail servers for STARTTLS command injection vulnerability";
+    homepage = "https://github.com/Email-Analysis-Toolkit/command-injection-tester";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ mib ];
+    mainProgram = "command-injection-tester";
+  };
+}
