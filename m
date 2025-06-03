From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: limit no-omit-leaf-frame-pointer to supported platforms
Date: Tue, 03 Jun 2025 18:43:17 +0000
Message-ID: <413673.rc2124650029@nixpkgs.nixlore.dev>
In-Reply-To: <413673.rc2124612424@nixpkgs.nixlore.dev>
References: <413673@nixpkgs.nixlore.dev> <413673.rc2124612424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413673#discussion_r2124650029
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -805,8 +805,18 @@ stdenvNoCC.mkDerivation {
>      # number of general purpose registers. Keeping EBP available provides
>      # non-trivial performance benefits.
>      + optionalString (!targetPlatform.isx86_32) ''
> -      echo " -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer " >> $out/nix-support/cc-cflags-before
> +      echo " -fno-omit-frame-pointer " >> $out/nix-support/cc-cflags-before

It's because you had
```
echo " -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer " >> $out/nix-support/cc-cflags-before
```
But now you have
```
echo " -fno-omit-frame-pointer " >> $out/nix-support/cc-cflags-before
echo " -mno-omit-leaf-frame-pointer " >> $out/nix-support/cc-cflags-before
```
