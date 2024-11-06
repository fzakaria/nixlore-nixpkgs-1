From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mopidy: fix Python dependency collisions between extensions
Date: Wed, 06 Nov 2024 19:43:47 +0000
Message-ID: <354069.patch.45b28d976f0d@nixpkgs.nixlore.dev>
In-Reply-To: <354069@nixpkgs.nixlore.dev>
References: <354069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354069/commits/45b28d976f0d217e42a0173e61a21d0ec04a42ab
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #297539.
---
 nixos/modules/services/audio/mopidy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 198ca74359dc..3e0241c10b81 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -12,6 +12,7 @@ let
 
   mopidyEnv = buildEnv {
     name = "mopidy-with-extensions-${mopidy.version}";
+    ignoreCollisions = true;
     paths = closePropagation cfg.extensionPackages;
     pathsToLink = [ "/${mopidyPackages.python.sitePackages}" ];
     nativeBuildInputs = [ makeWrapper ];
