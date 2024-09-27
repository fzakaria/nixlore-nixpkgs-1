From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-containers: partially revert aa4570ca05597ef77605a8c3a5963a632e9023d6
Date: Fri, 27 Sep 2024 07:02:28 +0000
Message-ID: <344822.patch.307dda84c0bc@nixpkgs.nixlore.dev>
In-Reply-To: <344822@nixpkgs.nixlore.dev>
References: <344822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344822/commits/307dda84c0bc769bee32396f88f9047a55e15ddc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Word splitting is actually intentional here, as both of those variables
can (and often do) contain multiple flags.
---
 nixos/modules/virtualisation/nixos-containers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index ecab24099391..d3d3240a446b 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -159,8 +159,8 @@ let
       # containerInit and stage2 have to handle this as well.
       exec ${config.systemd.package}/bin/systemd-nspawn \
         --keep-unit \
-        -M "$INSTANCE" -D "$root" "$extraFlags" \
-        "$EXTRA_NSPAWN_FLAGS" \
+        -M "$INSTANCE" -D "$root" $extraFlags \
+        $EXTRA_NSPAWN_FLAGS \
         --notify-ready=yes \
         --kill-signal=SIGRTMIN+3 \
         --bind-ro=/nix/store \
