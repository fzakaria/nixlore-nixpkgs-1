From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/murmur: Drop CAP_NET_BIND_SERVICE capability
Date: Tue, 10 Dec 2024 04:26:10 +0000
Message-ID: <363816.patch.10c6189bc667@nixpkgs.nixlore.dev>
In-Reply-To: <363816@nixpkgs.nixlore.dev>
References: <363816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363816/commits/10c6189bc667040dddbb50057cd85c33aff40ae4
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This capability is only needed for privileged ports (lower than 1024).
There is not much reason to use these ports, so drop the capability.

Also, add a note to the 26.11 release notes.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 nixos/modules/services/networking/murmur.nix      | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4e6cc85f96f7..192f967e824c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -242,6 +242,9 @@
   of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
   make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_6;` in your configuration.
 
+- The capability `CAP_NET_BIND_SERVICE` was removed from the module {option}`services.murmur` as it's only needed for privileged ports (lower than 1024) and there is not
+  much reason to use these. So it's rather unusual to enable this capability by default, but users can still enable it in their configuration.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1bd7da5ecd97..761deb73889f 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -372,8 +372,8 @@ in
         Group = cfg.group;
 
         # service hardening
-        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
         MountAPIVFS = true;
