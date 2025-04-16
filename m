From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/greetd: assert that a session command has been defined
Date: Wed, 16 Apr 2025 13:38:55 +0000
Message-ID: <399215.patch.04c8e1b5464a@nixpkgs.nixlore.dev>
In-Reply-To: <399215@nixpkgs.nixlore.dev>
References: <399215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399215/commits/04c8e1b5464afc8f83e50d606bf66cd01e119f06
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/greetd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 9b34545cf0b7..a989cda51ec2 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -62,6 +62,13 @@ in
   };
   config = lib.mkIf cfg.enable {
 
+    assertions = [
+      {
+        assertion = cfg.settings ? initial_session.command || cfg.settings ? default_session.command;
+        message = "No session command defined for greetd.";
+      }
+    ];
+
     services.greetd.settings.terminal.vt = lib.mkDefault cfg.vt;
     services.greetd.settings.default_session.user = lib.mkDefault "greeter";
 
