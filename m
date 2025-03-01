From: "Rexiel Scarlet" <37258415+Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gpu-screen-recorder: add gpu-screen-recorder to environment.systemPackages
Date: Sat, 01 Mar 2025 17:15:48 +0000
Message-ID: <386152.patch.902f958f68ab@nixpkgs.nixlore.dev>
In-Reply-To: <386152@nixpkgs.nixlore.dev>
References: <386152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386152/commits/902f958f68ab8d64641d783180e0d27ef8146b9e
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure how this was overlooked but the gpu-screen-recorder
package is not included in environment.systemPackages like other programs.*.enable modules like kdeconnect, steam, etc.
---
 nixos/modules/programs/gpu-screen-recorder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 5a9401943dfe..2123b67d848a 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -34,6 +34,9 @@ in
       capabilities = "cap_sys_admin+ep";
       source = "${package}/bin/gsr-kms-server";
     };
+    environment.systemPackages = [
+        cfg.package
+    ];
   };
 
   meta.maintainers = with lib.maintainers; [ timschumi ];
