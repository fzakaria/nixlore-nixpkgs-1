From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 08 Apr 2025 15:28:16 +0000
Message-ID: <395169.c2786836223@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2786836223
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @reckenrode! I tried hitting things with this hammer to see what happened:
```diff
diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index 1d921a0bca8d..283bd0b06485 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -90,6 +90,8 @@ lib.pipe drv
               pkg.overrideAttrs (
                 previousAttrs:
                 lib.optionalAttrs ((!langC) || langJit || enableLibGccOutput) {
+                  NIX_DONT_SET_RPATH_TARGET = 1;
+
                   outputs = previousAttrs.outputs ++ lib.optionals enableLibGccOutput [ "libgcc" ];
                   # This is a separate phase because gcc assembles its phase scripts
                   # in bash instead of nix (we should fix that).
```
Then after a lengthy rebuild, same result:
```
dyld_info result/lib/libgccjit.0.dylib
result/lib/libgccjit.0.dylib [arm64]:
   duplicate LC_RPATH '@loader_path'
```
Unsure if this helps anything, but thought I'd share.
