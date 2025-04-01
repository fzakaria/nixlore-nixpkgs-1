From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Tue, 01 Apr 2025 20:18:36 +0000
Message-ID: <394620.c2770588004@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2770588004
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol @raboof  After analyzing the output with `diffoscope` and `otool`, I found that the main source of non-determinism on macos is the automatically generated UUID in the Mach-O dylib files. After addressing the UUID, the dylib still contained differences in the absolute Nix store paths. This was due to the default install_name being set to the full store path.
```diff
--- c/dylib.txt	2025-04-01 19:00:45
+++ d/dylib.txt	2025-04-01 19:01:24
@@ -1,4 +1,4 @@
-/nix/store/89vhrw326xy244kvid7qdc7h24ybvmyk-judy-1.0.5/lib/libJudy.1.dylib:
+/nix/store/89vhrw326xy244kvid7qdc7h24ybvmyk-judy-1.0.5.check/lib/libJudy.1.dylib:
 Load command 0
       cmd LC_SEGMENT_64
   cmdsize 552
@@ -206,7 +206,7 @@
 Load command 8
      cmd LC_UUID
  cmdsize 24
-    uuid 3F809A77-C200-3050-856B-E522A1F3599B
+    uuid 6451B4AD-F524-3CD9-8524-76E9F35B9DC9
 Load command 9
       cmd LC_BUILD_VERSION
   cmdsize 32
```
I was able to solve this by adding a `preConfigure` step with the linker flag `-Wl,-no_uuid` and overriding the install name to use a relative path. I learned about linker flags in the process and used otool for the first time. I'm really happy with these tasks—I’m learning a great deal 😅
