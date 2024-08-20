From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/vscode-remote-ssh: fix ocr, add timeout
Date: Tue, 20 Aug 2024 20:38:03 +0000
Message-ID: <336154.patch.0bd853aab8d4@nixpkgs.nixlore.dev>
In-Reply-To: <336154@nixpkgs.nixlore.dev>
References: <336154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336154/commits/0bd853aab8d458590c98f02d9f3e8fb57a97a49f
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscode-remote-ssh.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
index 2b2630ef87d2..278f2308cc16 100644
--- a/nixos/tests/vscode-remote-ssh.nix
+++ b/nixos/tests/vscode-remote-ssh.nix
@@ -14,7 +14,11 @@ import ./make-test-python.nix ({ lib, ... }@args: let
   inherit (pkgs.vscode.passthru) rev vscodeServer;
 in {
   name = "vscode-remote-ssh";
-  meta.maintainers = [ ];
+
+  meta = {
+    maintainers = [ ];
+    timeout = 600;
+  };
 
   nodes = let
     serverAddress = "192.168.0.2";
@@ -70,7 +74,11 @@ in {
       client.succeed("sudo -u alice code --remote=ssh-remote+root@server /root")
       client.wait_for_window("Visual Studio Code")
 
-      client.wait_for_text("Do you trust the authors" if should_succeed else "Disconnected from SSH")
+      if should_succeed:
+        ocr_text = "Do you trust"
+      else:
+        ocr_text = "Could not establish connection"
+      client.wait_for_text(ocr_text)
       client.screenshot(screenshot)
 
       if should_succeed:
