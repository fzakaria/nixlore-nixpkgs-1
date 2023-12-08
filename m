From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] darwin."10.13.6".Libc: Adopt
Date: Fri, 08 Dec 2023 22:26:26 +0000
Message-ID: <273012.patch.a9470a52f144@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012/commits/a9470a52f144a199f2c0b515e04cd5a236d657d2
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/Libc/10.13.6.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
index 9a9d00feb7eb..6874e2352eb4 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/10.13.6.nix
@@ -1,4 +1,4 @@
-{ appleDerivation', stdenvNoCC, ed, unifdef, fetchzip }:
+{ lib, appleDerivation', stdenvNoCC, ed, unifdef, fetchzip }:
 
 appleDerivation' stdenvNoCC {
   nativeBuildInputs = [ ed unifdef ];
@@ -24,4 +24,8 @@ appleDerivation' stdenvNoCC {
   '';
 
   appleHeaders = builtins.readFile ./headers-10.13.6.txt;
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
