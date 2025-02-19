From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Wed, 19 Feb 2025 13:19:05 +0000
Message-ID: <383377.patch.3764b73ba84c@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377/commits/3764b73ba84c8299628b56d6e236c479938a2a5c
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgresqlTestHook/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postgresqlTestHook/package.nix b/pkgs/by-name/po/postgresqlTestHook/package.nix
index e9e77b0bbe6f..84b57a4fe7a7 100644
--- a/pkgs/by-name/po/postgresqlTestHook/package.nix
+++ b/pkgs/by-name/po/postgresqlTestHook/package.nix
@@ -1,8 +1,15 @@
 { callPackage, makeSetupHook }:
 
-makeSetupHook {
+(makeSetupHook {
   name = "postgresql-test-hook";
   passthru.tests = {
     simple = callPackage ./test.nix { };
   };
-} ./postgresql-test-hook.sh
+} ./postgresql-test-hook.sh).overrideAttrs
+  # For shared memory on Darwin.
+  {
+    propagatedSandboxProfile = ''
+      (allow ipc-sysv-shm)
+      (allow ipc-sysv-sem)
+    '';
+  }
