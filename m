From: "Lucy" <lucy@nix2twink.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add warning for configuration file copy in flake systems
Date: Sun, 08 Dec 2024 02:09:17 +0000
Message-ID: <363021.patch.78e20633d9df@nixpkgs.nixlore.dev>
In-Reply-To: <363021@nixpkgs.nixlore.dev>
References: <363021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363021/commits/78e20633d9df3aa27846dc28d7adf9debae435a4
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index ed0ece19f2fa..a4cdfb585959 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -135,11 +135,10 @@ in
       type = types.bool;
       default = false;
       description = ''
-        If enabled, copies the NixOS configuration file
-        (usually {file}`/etc/nixos/configuration.nix`)
-        and links it from the resulting system
-        (getting to {file}`/run/current-system/configuration.nix`).
-        Note that only this single file is copied, even if it imports others.
+         If enabled, this option copies the NixOS
+         configuration file (usually {file} = /etc/nixos/configuration.nix) and symlinks it from the resulting system {{file} to /run/current-system/configuration.nix}
+         Note: that only this single file is copied, even if it import others.
+         Warning: This feature cannot be used when the system is configured as a flake.
       '';
     };
 
