From: "Coby Tamayo" <acobster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update release notes re: nixos-generate-config
Date: Fri, 06 Sep 2024 06:28:10 +0000
Message-ID: <339995.patch.a714708f9277@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995/commits/a714708f9277d69ae1ae382bd4637a1266354643
X-GitHub-Login: acobster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document possible breakage to automated installations
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3a4f2f869a2f..13daccf1613a 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -281,6 +281,8 @@
   add `vimPlugins.notmuch-vim` to your (Neo)vim configuration if you want the
   vim plugin.
 
+- The `nixos-generate-config` script now looks for hardware devices in a different order when generating `hardware-configuration.nix`, prioritizing devices under the `/dev/disk/by-label/*` glob over `/dev/disk/by-uuid/*` or `/dev/mapper/*`. This makes the manual installation process more robust (e.g. when porting config from a VM), but might break certain automated installation.
+
 - `prisma` and `prisma-engines` have been updated to version 6.0.1, which
   introduces several breaking changes. See the
   [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
