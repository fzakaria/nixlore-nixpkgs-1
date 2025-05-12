From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 18:08:59 +0000
Message-ID: <406306.c2873510535@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2873510535
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness sake; 19.2.2 can compile fine with arrow 20.0.0.
Since I'm not using s3select (I have enough curses on me as it stands) so I don't have a means of testing this, and given that the path forward is a downgrade of arrow (which I fully agree with) I won't shove this into prod.

However, for the brave:

Ceph 19.2.2 & Arrow 20.0.0 patch
```patch
From 11d03d72cf8f7252cb91530a6e353e24157d53a3 Mon Sep 17 00:00:00 2001
From: benaryorg <binary@benary.org>
Date: Mon, 12 May 2025 14:14:03 +0000
Subject: [PATCH] ceph: compatibility patch for arrow-cpp v20

Upstream PR: https://redirect.github.com/ceph/s3select/pull/169

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/tools/filesystems/ceph/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 52e3054b6ce7..06d2e3680d3b 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -368,9 +368,17 @@ rec {
     inherit src version;
 
     patches = [
+      # arrow-cpp 20.0.0 compat
       (fetchpatch2 {
-        name = "ceph-s3select-arrow-18-compat.patch";
-        url = "https://github.com/ceph/s3select/commit/f333ec82e6e8a3f7eb9ba1041d1442b2c7cd0f05.patch";
+        name = "Refactor-crypto-integration-with-arrow.patch";
+        url = "https://github.com/ceph/s3select/commit/8da50fe3138e72831efd935d0d41c329974ce760.patch";
+        hash = "sha256-RBNBZW8esbauDXM92y/pZOjDJCcvUkAeE+G8OJj84G0=";
+        stripLen = 1;
+        extraPrefix = "src/s3select/";
+      })
+      (fetchpatch2 {
+        name = "s3select-remove-compilation-warnings.patch";
+        url = "https://github.com/ceph/s3select/commit/95d2b17403c3dafc5f76e36ba694eec86c3b23e8.patch";
         hash = "sha256-21fi5tMIs/JmuhwPYMWtampv/aqAe+EoPAXZLJlOvgo=";
         stripLen = 1;
         extraPrefix = "src/s3select/";
-- 
2.47.2
```
