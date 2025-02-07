From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shadow: depend xauth on if a graphical desktop is enabled
Date: Fri, 07 Feb 2025 17:55:48 +0000
Message-ID: <380154.patch.d975d656b08e@nixpkgs.nixlore.dev>
In-Reply-To: <380154@nixpkgs.nixlore.dev>
References: <380154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380154/commits/d975d656b08ecd455228051dbb3584a0dece4cef
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/shadow.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index ba3235eef7d1..743b3ab462ea 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -209,7 +209,7 @@ in
         chfn.rootOK = true;
         su = {
           rootOK = true;
-          forwardXAuth = true;
+          forwardXAuth = config.services.graphical-desktop.enable;
           logFailures = true;
         };
         passwd = { };
