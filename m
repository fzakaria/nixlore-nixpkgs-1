From: "MunsMan" <munsman.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glance: fix broken server stats
Date: Thu, 03 Apr 2025 21:16:58 +0000
Message-ID: <395859.patch.2728be7c3150@nixpkgs.nixlore.dev>
In-Reply-To: <395859@nixpkgs.nixlore.dev>
References: <395859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395859/commits/2728be7c3150573a0e45c7cd77c03000520541f9
X-GitHub-Login: MunsMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glance.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index fbc310daea77..69170858f7c8 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -125,7 +125,7 @@ in
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectControlGroups = true;
-        ProcSubset = "pid";
+        ProcSubset = "all";
         RestrictNamespaces = true;
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
