From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] nixos/nufetch: init module: added test for module
Date: Wed, 28 May 2025 15:48:44 +0000
Message-ID: <411780.patch.f14fd1aad349@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/f14fd1aad3496474855babaafaf0ec800242f5d0
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nufetch.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/tests/nufetch.nix

diff --git a/nixos/tests/nufetch.nix b/nixos/tests/nufetch.nix
new file mode 100644
index 000000000000..a14dffaa6940
--- /dev/null
+++ b/nixos/tests/nufetch.nix
@@ -0,0 +1,25 @@
+{ pkgs, ... }:
+{
+  name = "nufetch";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ gignsky ];
+  };
+  nodes.machine = { ... }: {
+    environment.systemPackages = [];
+    programs.nufetch.enable = true;
+    virtualisation.memorySize = 512;
+  };
+
+  testScript =
+    ''
+      start_all()
+
+      machine.wait_for_unit("multi-user.target")
+
+      nufetch_output = machine.succeed("nufetch")
+      machine.log(nufetch_output)
+
+      neofetch_output = machine.succeed("neofetch")
+      machine.log(neofetch_output)
+    '';
+}
\ No newline at end of file
