From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Leverage new top-level `libc` in bootstrap, and simplify
Date: Fri, 06 Jun 2025 19:49:37 +0000
Message-ID: <414573.rc2132826996@nixpkgs.nixlore.dev>
In-Reply-To: <414573.patch.1c6586455c5c@nixpkgs.nixlore.dev>
References: <414573@nixpkgs.nixlore.dev> <414573.patch.1c6586455c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414573#discussion_r2132826996
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -221,7 +219,7 @@ let
>                    postFixup =
>                      (a.postFixup or "")
>                      + ''
> -                      echo "--sysroot=${lib.getDev (getLibc prevStage)}" >> $out/nix-support/cc-cflags
> +                      echo "--sysroot=${lib.getDev (prevStage.libc)}" >> $out/nix-support/cc-cflags

```suggestion
                      echo "--sysroot=${lib.getDev prevStage.libc}" >> $out/nix-support/cc-cflags
```
