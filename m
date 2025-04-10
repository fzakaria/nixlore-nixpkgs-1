From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/peertube: fix crash when import video
Date: Thu, 10 Apr 2025 11:34:34 +0000
Message-ID: <397648.patch.481a3f2549ec@nixpkgs.nixlore.dev>
In-Reply-To: <397648@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648/commits/481a3f2549ecbd910ca0273e47c46b3bdc6dc171
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index b2ae9d3374e1..2a676fd06673 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -34,6 +34,7 @@ let
     "@obsolete"
     "@privileged"
     "@setuid"
+    "@spawn"
   ];
 
   cfgService = {
