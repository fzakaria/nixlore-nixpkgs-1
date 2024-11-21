From: "Lucy" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: Add warning for configuration file copy in flake systems
Date: Thu, 21 Nov 2024 08:43:16 +0000
Message-ID: <357824.patch.a40cdbf503ab@nixpkgs.nixlore.dev>
In-Reply-To: <357824@nixpkgs.nixlore.dev>
References: <357824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357824/commits/a40cdbf503abeeda275fdf46559a134b8d80c00a
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds a warning to the documentation regarding the use of the
configuration file copy feature. It clarifies that this feature cannot
be used when the system is configured as a flake. Users are directed

This change aims to prevent confusion,
---
 nixos/modules/system/activation/top-level.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index ed0ece19f2fa..de37a1753133 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -135,11 +135,11 @@ in
       type = types.bool;
       default = false;
       description = ''
-        If enabled, copies the NixOS configuration file
-        (usually {file}`/etc/nixos/configuration.nix`)
-        and links it from the resulting system
-        (getting to {file}`/run/current-system/configuration.nix`).
-        Note that only this single file is copied, even if it imports others.
+       If enabled, this option copies the NixOS 
+       configuration file (usually {file}/etc/nixos/configuration.nix) 
+       and links it from the resulting system (resulting in {file}/run/current-system/configuration.nix). 
+       Note that only this single file is copied, even if it imports others.
+       Warning: This feature cannot be used when the system is configured as a flake. 
       '';
     };
 
