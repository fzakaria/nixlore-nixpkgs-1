From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickhouse: 23.3.13.6 -> 23.10.3.5
Date: Wed, 15 Nov 2023 00:30:16 +0000
Message-ID: <267033.c1811609412@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033#issuecomment-1811609412
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is because the wrapper assumes you are using lld.ld64, but ClickHouse is not. It’s trying to invoke lld directly, which doesn’t support the ld64-specific arguments in that mode and fails. According to https://github.com/ClickHouse/ClickHouse/commit/1845bfc6446f033475ae18799e20af4daface821, it’s doing that because lld.ld64 generates incompatible unwind information that causes the Debug build of the server to fail to start.

The following patch does two things:
* Suppresses an error due to an implicit integer to floating point conversion;
* Update: also add `-Wno-unneeded-internal-declaration`; and
* Use lld.ld64 again under the assumption this is not a Debug build (otherwise mark it broken on Darwin).

```patch
diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index f50037ab8b99..41da80bf8311 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -152,6 +152,10 @@ in mkDerivation rec {
     popd
 
     cargoSetupPostPatchHook() { true; }
+  '' + lib.optionalString stdenv.isDarwin ''
+    # Make sure Darwin invokes lld.ld64 not lld.
+    substituteInPlace cmake/tools.cmake \
+      --replace '--ld-path=''${LLD_PATH}' '-fuse-ld=lld'
   '';
 
   cmakeFlags = [
@@ -160,6 +164,12 @@ in mkDerivation rec {
     "-DENABLE_EMBEDDED_COMPILER=ON"
   ];
 
+  env = lib.optionalAttrs stdenv.isDarwin {
+    # Silence ``-Wimplicit-const-int-float-conversion` error in MemoryTracker.cpp and
+    # ``-Wno-unneeded-internal-declaration` TreeOptimizer.cpp.
+    NIX_CFLAGS_COMPILE = "-Wno-implicit-const-int-float-conversion -Wno-unneeded-internal-declaration";
+  };
+
   # https://github.com/ClickHouse/ClickHouse/issues/49988
   hardeningDisable = [ "fortify" ];
 
```
