From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bsdSetupHook: Do not define empty `DESTDIR`
Date: Sat, 29 Jun 2024 16:45:49 +0000
Message-ID: <323414.patch.b98dc9f0efff@nixpkgs.nixlore.dev>
In-Reply-To: <323414@nixpkgs.nixlore.dev>
References: <323414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323414/commits/b98dc9f0efff5667debcf1f7d1b655268c27b8db
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks OpenBSD, and isn't actually needed for the others after all.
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
