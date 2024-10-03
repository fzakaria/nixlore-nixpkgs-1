From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland, wayland-scanner: drop mainProgram
Date: Thu, 03 Oct 2024 09:56:01 +0000
Message-ID: <346084.rc1785951155@nixpkgs.nixlore.dev>
In-Reply-To: <346084.rc1785921414@nixpkgs.nixlore.dev>
References: <346084@nixpkgs.nixlore.dev> <346084.rc1785921414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346084#discussion_r1785951155
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
> @@ -42,7 +42,6 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      inherit (wayland.meta) homepage license maintainers;
> -    mainProgram = "wayland-scanner";

`nix` implementation uses `outPath` of a derivation: https://github.com/NixOS/nix/blob/master/src/nix/app.cc#L118 (which is an `out` for `wayland-scanner`, not `dev`).

But the `wayland-scanner` binary is located in `bin` output. I believe the default output is the first one defined in `outputs`. Right now it's `"out" "bin" "dev"`. For example the following hack would fix it:

```diff
--- a/pkgs/development/libraries/wayland/scanner.nix
+++ b/pkgs/development/libraries/wayland/scanner.nix
@@ -17,4 +17,4 @@ stdenv.mkDerivation {
   outputs = [
-    "out"
     "bin"
+    "out"
     "dev"
```

Fun fact: `lib.meta.getExe` does use `bin` output explicitly:

```
nix-repl> lib.meta.getExe wayland-scanner
"/nix/store/iays6aji5z3liq6jnz9fc92k7x4r0xkh-wayland-scanner-1.23.1-bin/bin/wayland-scanner"
```
