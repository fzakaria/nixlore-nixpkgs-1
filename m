From: "Tasos" <118274635+soulis-1256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] resolve out of scope mistake
Date: Thu, 03 Oct 2024 23:38:57 +0000
Message-ID: <346276.patch.0fb4a408b02c@nixpkgs.nixlore.dev>
In-Reply-To: <346276@nixpkgs.nixlore.dev>
References: <346276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346276/commits/0fb4a408b02ce846581250b4e29a683339374975
X-GitHub-Login: soulis-1256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index c44e77a67c20..ace4cd840948 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -351,7 +351,6 @@ in {
         Windows can unseal the encryption key.
       '';
     };
-  };
 
     defaultEntry = mkOption {
       default = null;
@@ -367,6 +366,7 @@ in {
         See <https://www.freedesktop.org/software/systemd/man/latest/loader.conf.html#Options>.
       '';
     };
+  };
 
   config = mkIf cfg.enable {
     assertions = [
