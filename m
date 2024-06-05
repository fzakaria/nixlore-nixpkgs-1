From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncdu on Darwin
Date: Wed, 05 Jun 2024 01:41:03 +0000
Message-ID: <287861.c2148703491@nixpkgs.nixlore.dev>
In-Reply-To: <287861@nixpkgs.nixlore.dev>
References: <287861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287861#issuecomment-2148703491
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, but AFAICT the `OSVersionDetectionFail` error still occurs if the sandbox is enabled. Adding the previously mentioned paths to `__impureHostDeps` fixes it with `sandbox = relaxed`: 

```diff
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index f3c725e1e5ce..e9180a9281ad 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     llvm
   ]);
 
+  __impureHostDeps = lib.optionals stdenv.isDarwin [
+    "/System/Library/CoreServices/SystemVersion.plist"
+    "/System/Library/CoreServices/.SystemVersionPlatform.plist"
+  ];
+
   env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
 
   # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
```
