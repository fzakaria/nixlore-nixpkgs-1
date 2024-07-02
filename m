From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 22:11:41 +0000
Message-ID: <324155.rc1663221801@nixpkgs.nixlore.dev>
In-Reply-To: <324155.patch.d44ffe57b2f0@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.patch.d44ffe57b2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663221801
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
> [...]
>      }"
>      "-DENABLE_CLI=ON"
> -  ] ++ lib.optional (!stdenv.isAarch64) "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
> +  ] ++ lib.optional  (darwin.apple_sdk ? sdk) "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
>  
>    buildInputs = [ openpam ]
> -    ++ lib.optional (!stdenv.isAarch64) darwin.apple_sdk.sdk;
> +    ++ lib.optional (darwin.apple_sdk ? sdk) darwin.apple_sdk.sdk;

pam-reattach builds for me without adding the SDK, so I think it can be dropped. `CMAKE_OSX_ARCHITECTURES` can also be defined as `"-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"` (but GitHub won’t let me comment on those lines).

This is the patch I used locally to build it (with some extra changes to `cmakeFlags`):

```patch
diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
index 4350865080f0..4a20d7dd93f8 100644
--- a/pkgs/os-specific/darwin/pam-reattach/default.nix
+++ b/pkgs/os-specific/darwin/pam-reattach/default.nix
@@ -12,17 +12,11 @@ stdenv.mkDerivation rec {
   };
 
   cmakeFlags = [
-    "-DCMAKE_OSX_ARCHITECTURES=${
-      if stdenv.hostPlatform.system == "x86_64-darwin" then
-        "x86_64"
-      else
-        "arm64"
-    }"
-    "-DENABLE_CLI=ON"
-  ] ++ lib.optional (!stdenv.isAarch64) "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+    (lib.cmakeBool "ENABLE_CLI" true)
+  ];
 
-  buildInputs = [ openpam ]
-    ++ lib.optional (!stdenv.isAarch64) darwin.apple_sdk.sdk;
+  buildInputs = [ openpam ];
 
   nativeBuildInputs = [ cmake ];
 
```
