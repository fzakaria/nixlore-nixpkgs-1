From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fastnetmon-advanced: work around #297756
Date: Wed, 27 Mar 2024 14:14:21 +0000
Message-ID: <299510.patch.62b7cbc78d29@nixpkgs.nixlore.dev>
In-Reply-To: <299510@nixpkgs.nixlore.dev>
References: <299510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299510/commits/62b7cbc78d29df20d5534060a9c78add0cec227a
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/fastnetmon-advanced.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
index 26e8ad8b76d9..e917149d6ae7 100644
--- a/nixos/modules/services/networking/fastnetmon-advanced.nix
+++ b/nixos/modules/services/networking/fastnetmon-advanced.nix
@@ -146,6 +146,7 @@ in {
       };
     };
 
+    services.dbus.implementation = "broker"; # workaround for https://github.com/NixOS/nixpkgs/issues/297756
     security.polkit.enable = true;
     security.polkit.extraConfig = ''
       polkit.addRule(function(action, subject) {
