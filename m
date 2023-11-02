From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] Remove manual section on networking.localCommands
Date: Thu, 02 Nov 2023 07:58:51 +0000
Message-ID: <264967.patch.0003531ccfa8@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/0003531ccfa8858e8391c8143279bad0f6caf4c9
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example is outdated, as NixOS's networking options have supported
static IPv6 configuration for a long time now.

With networkd being enabled by default, networking.localCommands loses
further relevance and should only be used in extremely niche use cases
-- and certainly not encouraged for use cases as common as setting
IPv6 addresses.
---
 .../ad-hoc-network-config.section.md              | 15 ---------------
 .../manual/configuration/networking.chapter.md    |  1 -
 2 files changed, 16 deletions(-)
 delete mode 100644 nixos/doc/manual/configuration/ad-hoc-network-config.section.md

diff --git a/nixos/doc/manual/configuration/ad-hoc-network-config.section.md b/nixos/doc/manual/configuration/ad-hoc-network-config.section.md
deleted file mode 100644
index ecb06ad984a3..000000000000
--- a/nixos/doc/manual/configuration/ad-hoc-network-config.section.md
+++ /dev/null
@@ -1,15 +0,0 @@
-# Ad-Hoc Configuration {#ad-hoc-network-config}
-
-You can use [](#opt-networking.localCommands) to
-specify shell commands to be run at the end of `network-setup.service`. This
-is useful for doing network configuration not covered by the existing NixOS
-modules. For instance, to statically configure an IPv6 address:
-
-```nix
-{
-  networking.localCommands =
-    ''
-      ip -6 addr add 2001:610:685:1::1/64 dev eth0
-    '';
-}
-```
diff --git a/nixos/doc/manual/configuration/networking.chapter.md b/nixos/doc/manual/configuration/networking.chapter.md
index abbd9766f173..128c337e6907 100644
--- a/nixos/doc/manual/configuration/networking.chapter.md
+++ b/nixos/doc/manual/configuration/networking.chapter.md
@@ -10,7 +10,6 @@ ipv4-config.section.md
 ipv6-config.section.md
 firewall.section.md
 wireless.section.md
-ad-hoc-network-config.section.md
 renaming-interfaces.section.md
 ```
 <!-- TODO: OpenVPN, NAT -->
