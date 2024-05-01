From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/promtail: check-syntax in preStart
Date: Wed, 01 May 2024 18:27:17 +0000
Message-ID: <308335.patch.7666eadc6916@nixpkgs.nixlore.dev>
In-Reply-To: <308335@nixpkgs.nixlore.dev>
References: <308335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308335/commits/7666eadc69167dc1a49e7f1cf4cf3f237037db19
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 nixos/modules/services/logging/promtail.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index a34bc07b6ab2..9eccd34cef23 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -41,6 +41,10 @@ in {
       wantedBy = [ "multi-user.target" ];
       stopIfChanged = false;
 
+      preStart = ''
+        ${lib.getExe pkgs.promtail} -config.file=${prettyJSON cfg.configuration} -check-syntax
+      '';
+
       serviceConfig = {
         Restart = "on-failure";
         TimeoutStopSec = 10;
