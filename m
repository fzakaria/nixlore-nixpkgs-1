From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/orca: Make available to gdm greeter
Date: Tue, 20 May 2025 00:00:10 +0000
Message-ID: <408899.patch.06b29e991b4a@nixpkgs.nixlore.dev>
In-Reply-To: <408899@nixpkgs.nixlore.dev>
References: <408899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408899/commits/06b29e991b4aeecd74d18e28c6aa83341791187d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the greeter is unable to see `orca` program on `PATH`
and so `${gdm}/share/gdm/greeter/autostart/orca-autostart.desktop`
will fail to start it. As a result, screen reader would not work
on the login screen.
---
 nixos/modules/services/accessibility/orca.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index 4487afba103c..e624ffa23a33 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -20,6 +20,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
+    systemd.services.display-manager.path = [ cfg.package ];
     services.speechd.enable = true;
   };
 }
