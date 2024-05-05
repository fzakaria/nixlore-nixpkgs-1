From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frigate: drop BindPaths from systemd service
Date: Sun, 05 May 2024 18:23:11 +0000
Message-ID: <309341.patch.f45e2f7604d2@nixpkgs.nixlore.dev>
In-Reply-To: <309341@nixpkgs.nixlore.dev>
References: <309341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309341/commits/f45e2f7604d202ce2abb3d5a4b1e116f6ac219ed
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrations have been working well even with misconfigured BindPaths => removing
---
 nixos/modules/services/video/frigate.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 81ae45d70e48..c3ec4a3c76c3 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -427,10 +427,6 @@ in
         PrivateTmp = true;
         CacheDirectory = "frigate";
         CacheDirectoryMode = "0750";
-
-        BindPaths = [
-          "${cfg.package}/share/frigate/migrations:/migrations"
-        ];
       };
     };
   };
