From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/hound: set reasonable default for dbpath
Date: Tue, 25 Jun 2024 22:58:33 +0000
Message-ID: <322508.patch.ccd042b9695d@nixpkgs.nixlore.dev>
In-Reply-To: <322508@nixpkgs.nixlore.dev>
References: <322508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322508/commits/ccd042b9695d0afbe62a5f9f8bd484b0eb2556d5
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/hound.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
index 9715e478e53a..7aca1adc19b0 100644
--- a/nixos/modules/services/search/hound.nix
+++ b/nixos/modules/services/search/hound.nix
@@ -92,6 +92,10 @@ in {
       '';
     };
 
+    services.hound.settings = {
+      dbpath = "${config.services.hound.home}/data";
+    };
+
     systemd.services.hound = {
       description = "Hound Code Search";
       wantedBy = [ "multi-user.target" ];
