From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] turbo: 1.13.2 -> 2.0.11; modernize; adopt
Date: Mon, 29 Jul 2024 05:53:50 +0000
Message-ID: <328295.c2255001089@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295#issuecomment-2255001089
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried on Mac again, it seems like the hash changed again? Is this just me or are Vercel moving the tag? Also mac doesn't like autoPatchelfHook

```
diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index f8f671a5cf38..33cb3228110b 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     owner = "vercel";
     repo = "turbo";
     rev = "v${version}";
-    hash = "sha256-hthuKGbHKTcv/wDIw9Ltcwl6jXWLhsCyqC76+vQyC5U=";
+    hash = "sha256-lKKU4jzT6ab9Kc8bh3FXpEQ1TEzp7qUca74qyYz5OkY=";
   };
 
   patches = [
@@ -43,14 +43,13 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs =
     [
-      autoPatchelfHook
       capnproto
       extra-cmake-modules
       pkg-config
       protobuf
     ]
     # https://github.com/vercel/turbo/blob/ea740706e0592b3906ab34c7cfa1768daafc2a84/CONTRIBUTING.md#linux-dependencies
-    ++ lib.optional stdenv.isLinux lld;
+    ++ lib.optional stdenv.isLinux [lld autoPatchelfHook];
 
   buildInputs =
     [
```
