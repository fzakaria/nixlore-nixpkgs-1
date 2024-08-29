From: "Blake" <kapsikkum@kapsikkum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rust-motd: fix assertion after pam changes in #331784
Date: Thu, 29 Aug 2024 11:33:06 +0000
Message-ID: <338162.patch.32b09f611faf@nixpkgs.nixlore.dev>
In-Reply-To: <338162@nixpkgs.nixlore.dev>
References: <338162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338162/commits/32b09f611faf573946bd69c0b286b1fc82e04958
X-GitHub-Login: kapsikkum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/rust-motd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index 301b7cebb7f8..19f98868ee34 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -88,7 +88,7 @@ in {
   };
   config = lib.mkIf cfg.enable {
     assertions = [
-      { assertion = config.users.motd == null;
+      { assertion = config.users.motd == "";
         message = ''
           `programs.rust-motd` is incompatible with `users.motd`!
         '';
