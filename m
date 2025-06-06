From: "Peter Waller" <peter.waller@arm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add 25.05 release note for use of mkDefault in fileSystems
Date: Fri, 06 Jun 2025 09:09:18 +0000
Message-ID: <414467.patch.dc489f981f87@nixpkgs.nixlore.dev>
In-Reply-To: <414467@nixpkgs.nixlore.dev>
References: <414467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414467/commits/dc489f981f8723a50c883b96f1b2e40fd4f6b80c
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: https://github.com/NixOS/nixpkgs/pull/377406
---
 doc/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 11d54b19159f..6e059a00136f 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -427,6 +427,8 @@
   add `vimPlugins.notmuch-vim` to your (Neo)vim configuration if you want the
   vim plugin.
 
+- The fileSystems (e.g., `fileSystems."/"`) are now set by NixOS-implemented modules using `lib.mkDefault`, allowing wholesale overrides, but this means that overriding individual attributes (like `fsType` or `options`) without explicitly specifying `device` may result in missing required fields and errors such as `No device specified for mount point '/'` (https://github.com/NixOS/nixpkgs/pull/377406).
+
 - `prisma` and `prisma-engines` have been updated to version 6.7.0, which
   introduces several breaking changes. See the
   [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
