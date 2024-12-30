From: "Lucy" <lucy@Lucys-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add warning for configuration file copy in flake systems
Date: Mon, 30 Dec 2024 12:01:11 +0000
Message-ID: <369371.patch.cfb79620d823@nixpkgs.nixlore.dev>
In-Reply-To: <369371@nixpkgs.nixlore.dev>
References: <369371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369371/commits/cfb79620d823db0ad620b8c782d939fd525af00d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a1561bba6604e375846457e9ddfc5391c1a4e0a)
---
 nixos/modules/system/activation/top-level.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 47868a6862ff..85e5631e77a2 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -154,9 +154,10 @@ in
       description = ''
         If enabled, copies the NixOS configuration file
         (usually {file}`/etc/nixos/configuration.nix`)
-        and links it from the resulting system
+        and symlinks it from the resulting system
         (getting to {file}`/run/current-system/configuration.nix`).
         Note that only this single file is copied, even if it imports others.
+        Warning: This feature cannot be used when the system is configured by a flake
       '';
     };
 
