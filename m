From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: update supported platforms
Date: Fri, 10 May 2024 09:52:25 +0000
Message-ID: <310547.patch.67c69237561f@nixpkgs.nixlore.dev>
In-Reply-To: <310547@nixpkgs.nixlore.dev>
References: <310547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310547/commits/67c69237561f55a3919e4eb7a5962abd8e3e84e5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've switched to a list of supported platforms, rather than
unsupported ones, because it makes it easier to compare to upstream's
list for future updates.
---
 .../libraries/libseccomp/default.nix          | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
index 19ba1f2b8911..fa48d33742c3 100644
--- a/pkgs/development/libraries/libseccomp/default.nix
+++ b/pkgs/development/libraries/libseccomp/default.nix
@@ -40,17 +40,16 @@ stdenv.mkDerivation rec {
     mainProgram = "scmp_sys_resolver";
     homepage = "https://github.com/seccomp/libseccomp";
     license = licenses.lgpl21Only;
-    platforms = platforms.linux;
-    badPlatforms = [
-      "alpha-linux"
-      "loongarch64-linux"
-      "m68k-linux"
-      "microblaze-linux"
-      "microblazeel-linux"
-      "riscv32-linux"
-      "sparc-linux"
-      "sparc64-linux"
-    ];
+    # https://github.com/seccomp/libseccomp/blob/main/README.md#supported-architectures
+    platforms = intersectLists platforms.linux (
+      platforms.x86 ++
+      platforms.arm ++
+      platforms.aarch64 ++
+      platforms.mips ++
+      platforms.power ++
+      platforms.s390 ++
+      platforms.riscv64
+    );
     maintainers = with maintainers; [ thoughtpolice ];
   };
 }
