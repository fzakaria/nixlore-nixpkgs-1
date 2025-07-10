From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/peertube: fix crash when import video
Date: Thu, 10 Jul 2025 08:01:24 +0000
Message-ID: <423978.patch.c41140025fea@nixpkgs.nixlore.dev>
In-Reply-To: <423978@nixpkgs.nixlore.dev>
References: <423978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423978/commits/c41140025feaebdc6966a5020087e6fe407ec9f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 481a3f2549ecbd910ca0273e47c46b3bdc6dc171)
---
 nixos/modules/services/web-apps/peertube.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index c4b0186a77b4..7eb61da55bad 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -32,6 +32,7 @@ let
     "@obsolete"
     "@privileged"
     "@setuid"
+    "@spawn"
   ];
 
   cfgService = {
