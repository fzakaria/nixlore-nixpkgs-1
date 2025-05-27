From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/adguardhome: Update binary path
Date: Tue, 27 May 2025 09:50:54 +0000
Message-ID: <411348.patch.b59accc8e92c@nixpkgs.nixlore.dev>
In-Reply-To: <411348@nixpkgs.nixlore.dev>
References: <411348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411348/commits/b59accc8e92c3245771877ecd5c5a1d5b2be8bcc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiled binary filename has upper cases

(cherry picked from commit 6e99825c1830d6a816b26ac7d303d6e0832f4f74)
---
 nixos/modules/services/networking/adguardhome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index fc23d2af0b22..3d700d4584c4 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -36,7 +36,7 @@ let
       null;
 
   configFile = (settingsFormat.generate "AdGuardHome.yaml" settings).overrideAttrs (_: {
-    checkPhase = "${cfg.package}/bin/adguardhome -c $out --check-config";
+    checkPhase = "${cfg.package}/bin/AdGuardHome -c $out --check-config";
   });
 in
 {
