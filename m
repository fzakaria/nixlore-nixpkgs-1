From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove broken symlinks in android-ndk-toolchain
Date: Sun, 16 Feb 2025 10:42:32 +0000
Message-ID: <382182.rc1957295365@nixpkgs.nixlore.dev>
In-Reply-To: <382182.rc1957194186@nixpkgs.nixlore.dev>
References: <382182@nixpkgs.nixlore.dev> <382182.rc1957194186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382182#discussion_r1957295365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -133,10 +133,6 @@ rec {
>            ln -sf $tool $(echo $tool | sed 's/llvm-//')
>          done)
>  
> -      # handle last, as llvm-as is for llvm bytecode
> -      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/${targetPrefix}as
> -      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/as
> -

So after this change, we'll have this instead:

```
lrwxrwxrwx 1 nixbld nixbld         7 Feb 16 10:38 aarch64-unknown-linux-android-as -> llvm-as
lrwxrwxrwx 1 nixbld nixbld         7 Feb 16 10:38 as -> llvm-as
```

Shall we better do this change?

```diff
-      # handle last, as llvm-as is for llvm bytecode
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/${targetPrefix}as
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/as
+      # llvm-as is for llvm bytecode
+      rm $out/bin/${targetPrefix}as
+      rm $out/bin/as
```

Failing to find `as` could possibly be easier to debug later on than running the wrong one.
