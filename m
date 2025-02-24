From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: only enable ipv6 when networking.enableIPv6 is true
Date: Mon, 24 Feb 2025 13:38:23 +0000
Message-ID: <384766.patch.2f23a3ed8663@nixpkgs.nixlore.dev>
In-Reply-To: <384766@nixpkgs.nixlore.dev>
References: <384766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384766/commits/2f23a3ed866303d5345a2f69261a239995916d82
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/avahi-daemon.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 47b707f213f0..f266e623dc84 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -91,7 +91,8 @@ in
 
     ipv6 = lib.mkOption {
       type = lib.types.bool;
-      default = true;
+      default = config.networking.enableIPv6;
+      defaultText = lib.literalExpression "config.networking.enableIPv6";
       description = "Whether to use IPv6.";
     };
 
