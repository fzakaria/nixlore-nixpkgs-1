From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] softether: fix build for GCC 14
Date: Wed, 22 Jan 2025 21:16:25 +0000
Message-ID: <375656.c2608287581@nixpkgs.nixlore.dev>
In-Reply-To: <375656@nixpkgs.nixlore.dev>
References: <375656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375656#issuecomment-2608287581
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross is broken for different reasons. If you want, you can include:

```diff
diff --git a/pkgs/by-name/so/softether/package.nix b/pkgs/by-name/so/softether/package.nix
index abd112ce5e19..14cdb08a8009 100644
--- a/pkgs/by-name/so/softether/package.nix
+++ b/pkgs/by-name/so/softether/package.nix
@@ -27,10 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  preConfigure = ''
-    ./configure
-  '';
-
   buildPhase = ''
     mkdir -p $out/bin
     sed -i \
@@ -50,5 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    # internal build tool hamcorebuilder is difficult to build for the build platform
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 })
```
Otherwise I will take care of it in another PR.
