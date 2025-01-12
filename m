From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Sun, 12 Jan 2025 18:34:07 +0000
Message-ID: <371012.rc1912509216@nixpkgs.nixlore.dev>
In-Reply-To: <371012.patch.e540e5de9ebf@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev> <371012.patch.e540e5de9ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#discussion_r1912509216
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -97,9 +102,9 @@ rustPlatform.buildRustPackage {
>    cargoLock = {
>      lockFile = ./Cargo.lock;

Could use the new fetcher to avoid copying Cargo.lock into nixpkgs.
```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 5ac9463f0344..1e4bc1af870d 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -99,16 +99,8 @@ rustPlatform.buildRustPackage {
 
   cargoBuildFlags = [ "--workspace" ];
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-    outputHashes = {
-      "flash-lso-0.6.0" = "sha256-LMfJ97GoVxz7NIO1WRcDoJzxedg7/g5Cncx1natd4UQ=";
-      "h263-rs-0.1.0" = "sha256-t9yb3d0tiCf8eaK3PwIxsvsw1FH3VHHLLYWbHIxyezI=";
-      "jpegxr-0.3.1" = "sha256-zmFwTn37QB/dXEC2wTmGJRmpaJFskNxja5AQMLzJvcI=";
-      "nellymoser-rs-0.1.2" = "sha256-66yt+CKaw/QFIPeNkZA2mb9ke64rKcAw/6k/pjNYY04=";
-      "nihav_codec_support-0.1.0" = "sha256-HAJS4I6yyzQzCf+vmaFp1MWXpcUgFAHPxLhfMVXmN1c=";
-    };
-  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-q+9yhUjYolPlBt6W1xJPoyE7DgqDffEhkQqJmSX4y3Y=";
 
   meta = with lib; {
     description = "Adobe Flash Player emulator written in the Rust programming language";
```
