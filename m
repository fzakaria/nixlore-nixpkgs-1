From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/cinnamon: Remove polkit_gnome
Date: Thu, 28 Nov 2024 14:18:49 +0000
Message-ID: <359855.patch.d3b00bb894e5@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855/commits/d3b00bb894e577ebaf93d1fa6b89aa0eb8bd2b72
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cinnamon ships its own polkit agent.
https://github.com/linuxmint/cinnamon/commit/9945a8aca1550a19d377cdcb19f8addab994260e
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 3fda248ff5be..5b0a28d85f25 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -152,9 +152,6 @@ in
         # cinnamon-killer-daemon: provided by cinnamon-common
         networkmanagerapplet # session requirement - also nm-applet not needed
 
-        # For a polkit authentication agent
-        polkit_gnome
-
         # packages
         nemo-with-extensions
         gnome-online-accounts-gtk
