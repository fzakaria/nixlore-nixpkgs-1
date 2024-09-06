From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] bsdSetupHook: Do not define empty `DESTDIR`
Date: Fri, 06 Sep 2024 20:49:41 +0000
Message-ID: <340193.patch.e028de9dacc0@nixpkgs.nixlore.dev>
In-Reply-To: <340193@nixpkgs.nixlore.dev>
References: <340193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340193/commits/e028de9dacc0fb2acb0e17a78a4782d624bb2d82
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks OpenBSD, and isn't actually needed for the others after all.

(cherry picked from commit b98dc9f0efff5667debcf1f7d1b655268c27b8db)
---
 pkgs/os-specific/bsd/setup-hook.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index f9453708ab5d..bc8d372ca8b8 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -28,7 +28,6 @@ addMakeFlags() {
 
   # Definitions passed to share/mk/*.mk. Should be pretty simple -
   # eventually maybe move it to a configure script.
-  export DESTDIR=
   export USETOOLS=never
   export NOCLANGERROR=yes
   export NOGCCERROR=yes
