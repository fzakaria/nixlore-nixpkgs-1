From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libreswan: use `environment.etc."ipsec.secrets".text`
Date: Thu, 21 Nov 2024 07:18:52 +0000
Message-ID: <357775.patch.65933c9eb94c@nixpkgs.nixlore.dev>
In-Reply-To: <357775@nixpkgs.nixlore.dev>
References: <357775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357775/commits/65933c9eb94c185430dfbebd57cf4db65e9ae9f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to ensure compatibility with the networkmanager module, which
uses the `text` option.

(cherry picked from commit b294762bb9a992388a7cb6eecbebcb5bf73df87c)
---
 nixos/modules/services/networking/libreswan.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index a66ff3065224..04f565a2bf8f 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -125,7 +125,9 @@ in
 
     # Install configuration files
     environment.etc = {
-      "ipsec.secrets".source = "${pkgs.libreswan}/etc/ipsec.secrets";
+      "ipsec.secrets".text = ''
+        include ${pkgs.libreswan}/etc/ipsec.secrets
+      '';
       "ipsec.conf".source = "${pkgs.libreswan}/etc/ipsec.conf";
       "ipsec.d/01-nixos.conf".source = configFile;
     } // policyFiles;
