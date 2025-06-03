From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uki: add bootspec extension
Date: Tue, 03 Jun 2025 00:55:58 +0000
Message-ID: <413434.patch.cf79cfa2555a@nixpkgs.nixlore.dev>
In-Reply-To: <413434@nixpkgs.nixlore.dev>
References: <413434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413434/commits/cf79cfa2555a569e3b91132a1ded16da17e39051
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/uki.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index d9f4713b307c..0923326b0ffd 100644
--- a/nixos/modules/system/boot/uki.nix
+++ b/nixos/modules/system/boot/uki.nix
@@ -96,6 +96,10 @@ in
 
     boot.uki.configFile = lib.mkOptionDefault (format.generate "ukify.conf" cfg.settings);
 
+    boot.bootspec.extensions."org.nixos.uki" = {
+      uki = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+    };
+
     system.boot.loader.ukiFile =
       let
         name = config.boot.uki.name;
