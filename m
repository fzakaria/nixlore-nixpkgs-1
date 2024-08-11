From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] libsystemtap: Restrict supported platforms
Date: Sun, 11 Aug 2024 13:55:42 +0000
Message-ID: <333911.patch.062991df5332@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/062991df5332dd51f57ce19433ab29d85f4713f2
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow easy `lib.meta.availableOn stdenv.hostPlatform libsystemtap`.
---
 pkgs/development/libraries/libsystemtap/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libsystemtap/default.nix b/pkgs/development/libraries/libsystemtap/default.nix
index e0e5dd6aa0b4..c227f689074b 100644
--- a/pkgs/development/libraries/libsystemtap/default.nix
+++ b/pkgs/development/libraries/libsystemtap/default.nix
@@ -36,7 +36,8 @@ stdenv.mkDerivation {
     description = "Statically defined probes development files";
     homepage = "https://sourceware.org/systemtap/";
     license = licenses.bsd3;
-    platforms = platforms.unix;
+    platforms = elfutils.meta.platforms or platforms.unix;
+    badPlatforms = elfutils.meta.badPlatforms or [ ];
     maintainers = [ lib.maintainers.farlion ];
   };
 }
