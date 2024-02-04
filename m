From: "Vladimir Timofeenko" <9886026+VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] nixos/frigate: drop BindPaths from systemd service (#309341)
Date: Sun, 04 Feb 2024 12:22:34 +0000
Message-ID: <286267.patch.f41e387c2608@nixpkgs.nixlore.dev>
In-Reply-To: <286267@nixpkgs.nixlore.dev>
References: <286267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286267/commits/f41e387c26089989ab31d68210f9ba217e0ad4ae
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrations have been working well even with misconfigured BindPaths => removing
---
 nixos/modules/services/video/frigate.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 0e6bde447c03..c3ec4a3c76c3 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -427,10 +427,6 @@ in
         PrivateTmp = true;
         CacheDirectory = "frigate";
         CacheDirectoryMode = "0750";
-
-        BindPaths = [
-          "/migrations:${cfg.package}/share/frigate/migrations:ro"
-        ];
       };
     };
   };
