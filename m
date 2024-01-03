From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3 documentation fix
Date: Wed, 03 Jan 2024 23:59:54 +0000
Message-ID: <278599.patch.758c57bbc177@nixpkgs.nixlore.dev>
In-Reply-To: <278599@nixpkgs.nixlore.dev>
References: <278599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278599/commits/758c57bbc177584ca20ea47e1f45a1c09881d98b
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confuses noobs as to why they cannot pass in a derivation path
---
 nixos/modules/services/x11/window-managers/i3.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
index 5bb73cd0bfb1..200f56f9cbe4 100644
--- a/nixos/modules/services/x11/window-managers/i3.nix
+++ b/nixos/modules/services/x11/window-managers/i3.nix
@@ -16,6 +16,9 @@ in
       description = lib.mdDoc ''
         Path to the i3 configuration file.
         If left at the default value, $HOME/.i3/config will be used.
+
+        To pass in derivation paths from nix,
+        use pkgs.writeTextFile rather than builtins.toFile to provide this path.
       '';
     };
 
