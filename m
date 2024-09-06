From: "Coby Tamayo" <acobster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-generate-config: observe device label if present
Date: Fri, 06 Sep 2024 06:28:07 +0000
Message-ID: <339995.patch.a6ad7c1a8927@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995/commits/a6ad7c1a892750c33cf24ee44d853b90f57fcf18
X-GitHub-Login: acobster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially fixes #27789 by using matching devices found in `/dev/disk/by-label/*` before using any found in `by-uuid`.

Wil T's install tutorial explains the motivation: https://www.youtube.com/watch?v=axOxLJ4BWmY&t=1295s
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index cf4173638b1a..092742c6a9c2 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -320,7 +320,7 @@ sub findStableDevPath {
 
     my $st = stat($dev) or return $dev;
 
-    foreach my $dev2 (glob("/dev/stratis/*/*"), glob("/dev/disk/by-uuid/*"), glob("/dev/mapper/*"), glob("/dev/disk/by-label/*")) {
+    foreach my $dev2 (glob("/dev/stratis/*/*"), glob("/dev/disk/by-label/*"), glob("/dev/disk/by-uuid/*"), glob("/dev/mapper/*")) {
         my $st2 = stat($dev2) or next;
         return $dev2 if $st->rdev == $st2->rdev;
     }
