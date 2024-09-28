From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pdns: enable experimental-64bit-time_t-support-on-glibc
Date: Sat, 28 Sep 2024 18:13:49 +0000
Message-ID: <345153.patch.fcde12caebb1@nixpkgs.nixlore.dev>
In-Reply-To: <345153@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153/commits/fcde12caebb1bdd5a8e703c51f0952dbb24a90eb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/pdns/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
index e0b8d8216243..87b4f65eb51b 100644
--- a/pkgs/servers/dns/pdns/default.nix
+++ b/pkgs/servers/dns/pdns/default.nix
@@ -53,15 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     tinycdb
   ];
 
-  # Configure phase requires 64-bit time_t even on 32-bit platforms.
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.is32bit [
-      "-D_TIME_BITS=64"
-      "-D_FILE_OFFSET_BITS=64"
-    ]
-  );
-
   configureFlags = [
+    (lib.enableFeature stdenv.hostPlatform.is32bit "experimental-64bit-time_t-support-on-glibc")
     (lib.enableFeature false "silent-rules")
     (lib.enableFeature true "dns-over-tls")
     (lib.enableFeature true "unit-tests")
