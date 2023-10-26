From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Thu, 26 Oct 2023 05:16:40 +0000
Message-ID: <263446.c1780429545@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1780429545
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `xz` can automatically use multiple threads for *de*compression.  Compression can be multithreaded, but decompression is multithreaded only if the archive was specially prepared for this.

I carry the following patch locally to `chromium` for exactly this reason:
```diff
@@ -152,10 +165,19 @@ let
     inherit (upstream-info) version;
     inherit packageName buildType buildPath;

-    src = fetchurl {
-      url = "https://commondatastorage.googleapis.com/chromium-browser-official/chromium-${version}.tar.xz";
-      inherit (upstream-info) sha256;
-    };
+    src =
+      let xzball = fetchurl {
+            url = "https://commondatastorage.googleapis.com/chromium-browser-official/chromium-${version}.tar.xz";
+            inherit (upstream-info) sha256;
+          };
+      # xz decompression is single-threaded and this is a very
+      # large archive, so we decompress once-per-download instead
+      # of once-per-build.  If you use an advanced filesystem
+      # (zfs, btrfs) for /nix/store you'll get (parallelized)
+      # compression anyways.
+      in runCommand "chromium-${version}.tar" {} ''
+        ${buildPackages.xz}/bin/unxz < ${xzball} > $out
+      '';
```
From `man xz`:

>  Threaded  decompression  only  works  on files that contain multiple blocks with size information in block headers.  All large enough files compressed **in multi-threaded mode** meet this condition, but files compressed in single-threaded mode don't even if --block-size=size has been used.

This should probably wait until after 23.11
