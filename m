From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks/strip: include darwin-specific paths
Date: Sun, 29 Dec 2024 12:05:08 +0000
Message-ID: <369094.patch.c559662e801f@nixpkgs.nixlore.dev>
In-Reply-To: <369094@nixpkgs.nixlore.dev>
References: <369094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369094/commits/c559662e801f5dbdd83a63ae92e3ec62b5993af8
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/strip.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index 49a350af1fa5..f340ac49acd4 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -22,7 +22,7 @@ _doStrip() {
     #   push arrays all the way through this logic.
 
     # Strip only host paths by default. Leave targets as is.
-    stripDebugList=${stripDebugList[*]:-lib lib32 lib64 libexec bin sbin}
+    stripDebugList=${stripDebugList[*]:-lib lib32 lib64 libexec bin sbin Applications Library/Frameworks}
     stripDebugListTarget=${stripDebugListTarget[*]:-}
     stripAllList=${stripAllList[*]:-}
     stripAllListTarget=${stripAllListTarget[*]:-}
