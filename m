From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-5_0: fix building on aarch64-linux
Date: Sun, 14 Jul 2024 18:28:55 +0000
Message-ID: <327173.patch.9bed8a09f655@nixpkgs.nixlore.dev>
In-Reply-To: <327173@nixpkgs.nixlore.dev>
References: <327173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327173/commits/9bed8a09f65536edd12079115d5a92011c907ca1
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src/mongo/db/stats/counters.h:224:47: error: static assertion failed:
cache line spill
  224 |     static_assert(sizeof(decltype(_together)) <=
stdx::hardware_constructive_interference_size,
      |
~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
---
 pkgs/servers/nosql/mongodb/5.0.nix            |  6 ++-
 ...5-adjust-cache-alignment-assumptions.patch | 37 +++++++++++++++++++
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/nosql/mongodb/mongodb-4.4.15-adjust-cache-alignment-assumptions.patch

diff --git a/pkgs/servers/nosql/mongodb/5.0.nix b/pkgs/servers/nosql/mongodb/5.0.nix
index f69ad97f8ac6..466781cf2c03 100644
--- a/pkgs/servers/nosql/mongodb/5.0.nix
+++ b/pkgs/servers/nosql/mongodb/5.0.nix
@@ -31,6 +31,10 @@ buildMongoDB {
     ./fix-gcc-Wno-exceptions-5.0.patch
     # Fix building with python 3.12 since the imp module was removed
     ./mongodb-python312.patch
-  ] ++ variants.patches;
+  ] ++ variants.patches
+    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    # src/mongo/db/stats/counters.h:224:47: error: static assertion failed: cache line spill
+    ./mongodb-4.4.15-adjust-cache-alignment-assumptions.patch
+  ];
   passthru.tests = { inherit (nixosTests) mongodb; };
 }
diff --git a/pkgs/servers/nosql/mongodb/mongodb-4.4.15-adjust-cache-alignment-assumptions.patch b/pkgs/servers/nosql/mongodb/mongodb-4.4.15-adjust-cache-alignment-assumptions.patch
new file mode 100644
index 000000000000..27c4a2da4d4a
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/mongodb-4.4.15-adjust-cache-alignment-assumptions.patch
@@ -0,0 +1,37 @@
+From 5c9e0d0fc9188bab0ae09c9c33df01938b0c1b6c Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Thu, 14 Apr 2022 09:25:33 -0700
+Subject: [PATCH] server: Adjust the cache alignment assumptions
+
+aarch64 has 256 for hardware_destructive_interference_size and gcc 12
+has added a warning to complain about mismatches which results in
+static_assert failures
+
+In file included from src/mongo/s/commands/cluster_find_cmd.cpp:39:
+src/mongo/db/stats/counters.h:185:47: error: static assertion failed: cache line spill
+ 185 |     static_assert(sizeof(decltype(_together)) <= stdx::hardware_constructive_interference_size,
+     |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+The structure need to ensure true sharing for both the elements
+so align it to hardware_constructive_interference_size instead
+
+Upstream-Status: Reported [https://jira.mongodb.org/browse/SERVER-65664]
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/mongo/db/stats/counters.h | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+--- a/src/mongo/db/stats/counters.h
++++ b/src/mongo/db/stats/counters.h
+@@ -182,8 +182,8 @@ private:
+         AtomicWord<long long> requests{0};
+     };
+     CacheAligned<Together> _together{};
+-    static_assert(sizeof(decltype(_together)) <= stdx::hardware_constructive_interference_size,
+-                  "cache line spill");
++    static_assert(sizeof(Together) <= stdx::hardware_constructive_interference_size,
++                   "cache line spill");
+
+     CacheAligned<AtomicWord<long long>> _logicalBytesOut{0};
+
