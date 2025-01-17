From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tzupdate: be resilient to network issues tzupdate experiences
Date: Fri, 17 Jan 2025 08:36:51 +0000
Message-ID: <374485.patch.9bd20c90a7c1@nixpkgs.nixlore.dev>
In-Reply-To: <374485@nixpkgs.nixlore.dev>
References: <374485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374485/commits/9bd20c90a7c150e1909872dfd8e5922902c1d6dc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tzupdate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/tzupdate.nix b/nixos/modules/services/misc/tzupdate.nix
index 188ef95e185d..d100e620337b 100644
--- a/nixos/modules/services/misc/tzupdate.nix
+++ b/nixos/modules/services/misc/tzupdate.nix
@@ -28,6 +28,7 @@ in {
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       script = ''
+        set -uo pipefail
         timedatectl set-timezone "$(${lib.getExe pkgs.tzupdate} --print-only)"
       '';
 
