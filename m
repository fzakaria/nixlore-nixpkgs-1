From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/plasma6: enable signond
Date: Thu, 19 Sep 2024 13:10:19 +0000
Message-ID: <343023.patch.2188879c88d8@nixpkgs.nixlore.dev>
In-Reply-To: <343023@nixpkgs.nixlore.dev>
References: <343023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343023/commits/2188879c88d84c76b946d7fb6b54e85b72595a65
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 2df28c80e8a1..892779d4f79d 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -315,5 +315,14 @@ in {
       serviceConfig.Type = "oneshot";
       script = activationScript;
     };
+
+    services.signond = {
+      enable = true;
+      package = kdePackages.signond;
+      plugins = with kdePackages; [
+        signon-plugin-oauth2
+        signon-kwallet-extension
+      ];
+    };
   };
 }
