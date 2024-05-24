From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frigate: fix BindPaths syntax
Date: Fri, 24 May 2024 16:25:22 +0000
Message-ID: <314325.patch.a170c5286fdc@nixpkgs.nixlore.dev>
In-Reply-To: <314325@nixpkgs.nixlore.dev>
References: <314325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314325/commits/a170c5286fdc2c7458e1b2eaee851ba4b6465e07
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current BindPaths directive shows an error on every Frigate start:

    Invalid option string, ignoring setting: ro

BindPaths takes two options: "rbind/norbind" which govern whether the
bind mount is recursive.

The directive syntax is:

    <source>:<target?>:<option?>

This change resolves the error and corrects the BindPaths syntax.

Alternative implementation is to use `BindReadOnlyPaths`, but the source
for the mount is nix store which is read only to begin with.

(cherry picked from commit e1b8b27458282278f31911326615c535558dba8a)
---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 0e6bde447c03..81ae45d70e48 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -429,7 +429,7 @@ in
         CacheDirectoryMode = "0750";
 
         BindPaths = [
-          "/migrations:${cfg.package}/share/frigate/migrations:ro"
+          "${cfg.package}/share/frigate/migrations:/migrations"
         ];
       };
     };
