From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] motif: fix disabling demos
Date: Tue, 28 May 2024 10:49:45 +0000
Message-ID: <315315.patch.14e88eacf70d@nixpkgs.nixlore.dev>
In-Reply-To: <315315@nixpkgs.nixlore.dev>
References: <315315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315315/commits/14e88eacf70d3e86608576411a83184d8f70c84c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous sed expression didn't work, even in the commit that added
it.

Fixes: 68c003b256ad ("motif: fixup build after automake update #28232")
(cherry picked from commit 9cfffcd54a0a34889b2d2cc5d9263fb70c1b10ef)
---
 pkgs/development/libraries/motif/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
index 92d0098fc984..083c839ec557 100644
--- a/pkgs/development/libraries/motif/default.nix
+++ b/pkgs/development/libraries/motif/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ libXp libXau ];
 
   prePatch = lib.optionalString (!demoSupport) ''
-    sed '/^SUBDIRS =,^$/s/\<demos\>//' -i Makefile.{am,in}
+    sed 's/\<demos\>//' -i Makefile.{am,in}
   '';
 
   patches = [
