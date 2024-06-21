From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] release-cross.nix: test cross compilation to x86_64-openbsd
Date: Fri, 21 Jun 2024 01:10:36 +0000
Message-ID: <321382.patch.f3784de553d1@nixpkgs.nixlore.dev>
In-Reply-To: <321382@nixpkgs.nixlore.dev>
References: <321382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321382/commits/f3784de553d1dd8f872f55a7e70216a86b02f762
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is less mature than the other two, but we are in the process of
making it better, and caching helps.

(cherry picked from commit dc1bb1e780787e2dfa11b954bb77397dd2eb5fff)
---
 pkgs/top-level/release-cross.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index d6896155c920..4b41dc5bdcd2 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -258,6 +258,7 @@ in
 
   x86_64-freebsd = mapTestOnCross systems.examples.x86_64-freebsd common;
   x86_64-netbsd = mapTestOnCross systems.examples.x86_64-netbsd common;
+  x86_64-openbsd = mapTestOnCross systems.examples.x86_64-openbsd common;
 
   # we test `embedded` instead of `linuxCommon` because very few packages
   # successfully cross-compile to Redox so far
