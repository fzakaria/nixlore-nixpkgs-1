From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bsdSetupHook: Do not define empty `DESTDIR`
Date: Sat, 29 Jun 2024 17:37:33 +0000
Message-ID: <323431.patch.e028de9dacc0@nixpkgs.nixlore.dev>
In-Reply-To: <323431@nixpkgs.nixlore.dev>
References: <323431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323431/commits/e028de9dacc0fb2acb0e17a78a4782d624bb2d82
X-GitHub-Login: github-actions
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
