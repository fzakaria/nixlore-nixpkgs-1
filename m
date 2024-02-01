From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] Enable uinput with xppen
Date: Thu, 01 Feb 2024 22:52:00 +0000
Message-ID: <285660.patch.5c5ca9ded388@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/5c5ca9ded388984a6075b11af6a18cb5259e8208
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index 4b445d4f64f0..f40fabdfa277 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -11,6 +11,8 @@ in
   };
 
   config = mkIf cfg.enable {
+    hardware.uinput.enable = true;
+
     environment.systemPackages = [
       cfg.package
     ];
