From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] darwin."10.13.6".Libm: Adopt
Date: Fri, 08 Dec 2023 22:28:54 +0000
Message-ID: <273014.patch.2111dfec11e3@nixpkgs.nixlore.dev>
In-Reply-To: <273014@nixpkgs.nixlore.dev>
References: <273014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273014/commits/2111dfec11e350483a381299cb5df06f5cfb6cf8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/Libm/default.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libm/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libm/default.nix
index 931bebeae5dd..e1d88a2b3084 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libm/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libm/default.nix
@@ -1,4 +1,4 @@
-{ appleDerivation', stdenvNoCC }:
+{ lib, appleDerivation', stdenvNoCC }:
 
 appleDerivation' stdenvNoCC {
   patches = [
@@ -15,4 +15,8 @@ appleDerivation' stdenvNoCC {
     cp Source/Intel/fenv.h $out/include
     cp Source/complex.h    $out/include
   '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
