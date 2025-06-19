From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unbound: support DNS over QUIC (RFC 9250)
Date: Thu, 19 Jun 2025 14:58:14 +0000
Message-ID: <417917.c2988414996@nixpkgs.nixlore.dev>
In-Reply-To: <417917@nixpkgs.nixlore.dev>
References: <417917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417917#issuecomment-2988414996
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index af453831141b..8795b623a93b 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -20,7 +20,7 @@
   nixosTests,
   ngtcp2,
   quictls,
-  fetchpatch,
+  fetchpatch2,
   #
   # By default unbound will not be built with systemd support. Unbound is a very
   # common dependency. The transitive dependency closure of systemd also
@@ -69,12 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "release-${finalAttrs.version}";
     hash = "sha256-a9WNUVDy7ORB40VFUhkUxEaBho+HVNJ105AqdGDr+tI=";
   };
-  patches = lib.optionals withDoQ [ (fetchpatch {
-    name = "ngtcp2 version bump";
-    url = "https://github.com/NLnetLabs/unbound/compare/release-1.23.0...a1d68cdc963857f23896dbd92720802efbbc7f04.patch";
-    hash = "sha256-WdUKxDkbhzBOVAdwUPTjMCjZX4u1hGw+sKUsprJ74B0=";
-    excludes = ["doc/"];
-  }) ];
+  patches = lib.optionals withDoQ [
+    (fetchpatch2 {
+      name = "ngtcp2 version bump";
+      url = "https://github.com/NLnetLabs/unbound/commit/a1d68cdc963857f23896dbd92720802efbbc7f04.patch?full_index=1";
+      hash = "sha256-6vYUyJDY81AU72UQxLTJLEd8GtJPigzGMKA6YtM2AfQ=";
+      excludes = [ "doc/Changelog" ];
+    })
+  ];
   outputs = [
     "out"
     "lib"
```
This applies and starts building, not sure whether it actually *works* though
