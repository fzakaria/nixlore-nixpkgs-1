From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] jq: fix build for musl
Date: Fri, 04 Jul 2025 14:10:29 +0000
Message-ID: <422427.patch.4f6cd9653618@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/4f6cd9653618a31edc9015cd2e14f2d87b6ef7f4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jq/musl.patch  | 31 +++++++++++++++++++++++++++++++
 pkgs/by-name/jq/jq/package.nix | 17 +++++++++--------
 2 files changed, 40 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/jq/jq/musl.patch

diff --git a/pkgs/by-name/jq/jq/musl.patch b/pkgs/by-name/jq/jq/musl.patch
new file mode 100644
index 000000000000..3632899882e7
--- /dev/null
+++ b/pkgs/by-name/jq/jq/musl.patch
@@ -0,0 +1,31 @@
+From 63e9449a8142ce30c83fcd7e9396e5de9843774e Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Thu, 3 Jul 2025 11:00:13 +0200
+Subject: [PATCH] jq.test: drop non-portable %F test
+
+%F is a non-portable GNU extension, not supported by all strptime
+implementations (for example musl's).
+
+Link: https://github.com/jqlang/jq/pull/3365
+---
+ tests/jq.test | 4 ----
+ 1 file changed, 4 deletions(-)
+
+diff --git a/tests/jq.test b/tests/jq.test
+index 4ecf72f..6bfb6f8 100644
+--- a/tests/jq.test
++++ b/tests/jq.test
+@@ -1848,10 +1848,6 @@ try ["OK", strflocaltime({})] catch ["KO", .]
+ "2015-03-05T23:51:47Z"
+ [[2015,2,5,23,51,47,4,63],1425599507]
+ 
+-[strptime("%FT%T")|(.,mktime)]
+-"2025-06-07T08:09:10"
+-[[2025,5,7,8,9,10,6,157],1749283750]
+-
+ # Check day-of-week and day of year computations
+ # (should trip an assert if this fails)
+ last(range(365 * 67)|("1970-03-01T01:02:03Z"|strptime("%Y-%m-%dT%H:%M:%SZ")|mktime) + (86400 * .)|strftime("%Y-%m-%dT%H:%M:%SZ")|strptime("%Y-%m-%dT%H:%M:%SZ"))
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 5193a5f5263a..66cae1f2c1b1 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -30,14 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  # tortured syntax to avoid rebuilds
-  # needed because epoch conversion test here is right at the end of 32 bit integer space
-  # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
-  # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferrable, but breaks with dynamic linking,
-  # unless done globally in stdenv for all of 32 bit.
-  ${if stdenv.hostPlatform.is32bit then "patches" else null} = [
-    ./disable-end-of-epoch-conversion-test.patch
-  ];
+  patches =
+    [ ./musl.patch ]
+    ++ lib.optionals stdenv.hostPlatform.is32bit [
+      # needed because epoch conversion test here is right at the end of 32 bit integer space
+      # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
+      # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferrable, but breaks with dynamic linking,
+      # unless done globally in stdenv for all of 32 bit.
+      ./disable-end-of-epoch-conversion-test.patch
+    ];
 
   # https://github.com/jqlang/jq/issues/2871
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
