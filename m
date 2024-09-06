From: "Coby Tamayo" <acobster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] document label over UUID priority in a comment
Date: Fri, 06 Sep 2024 06:28:08 +0000
Message-ID: <339995.patch.f6d1b75e4f5f@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995/commits/f6d1b75e4f5feeb61fb3a0f58780f25f82777d2b
X-GitHub-Login: acobster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 092742c6a9c2..ba78469f564d 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -320,6 +320,7 @@ sub findStableDevPath {
 
     my $st = stat($dev) or return $dev;
 
+    # NOTE: device labels should be honored over UUIDs, since UUIDs can change on reinstall (e.g. when porting config from a VM).
     foreach my $dev2 (glob("/dev/stratis/*/*"), glob("/dev/disk/by-label/*"), glob("/dev/disk/by-uuid/*"), glob("/dev/mapper/*")) {
         my $st2 = stat($dev2) or next;
         return $dev2 if $st->rdev == $st2->rdev;
