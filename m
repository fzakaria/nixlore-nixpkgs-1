From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/system/earlyoom.nix
Date: Tue, 10 Dec 2024 13:28:25 +0000
Message-ID: <363918.patch.12fb93f6c189@nixpkgs.nixlore.dev>
In-Reply-To: <363918@nixpkgs.nixlore.dev>
References: <363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363918/commits/12fb93f6c189202d868cd3f94978fadf9f5da799
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: j-k <dev@j-k.io>
---
 nixos/modules/services/system/earlyoom.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index 45f1074b0031..efe002e87561 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -198,7 +198,10 @@ in
       IPAddressDeny = true;
       RestrictAddressFamilies = "AF_UNIX";
       SystemCallArchitectures = "native";
-      SystemCallFilter = ["@system-service" "~@resources @privileged"];
+      SystemCallFilter = [
+        "@system-service process_mrelease"
+        "~@privileged"
+      ];
     };
   };
 
