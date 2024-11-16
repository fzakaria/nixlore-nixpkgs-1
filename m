From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 16:56:36 +0000
Message-ID: <354535.rc1845084148@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1845011266@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1845011266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845084148
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -203,8 +207,10 @@ rec {
>      if test -n "$origBuilder" -a ! -e /.debug; then
>        exec < /dev/null
>        ${coreutils}/bin/touch /.debug
> -      $origBuilder $origArgs
> -      echo $? > /tmp/xchg/in-vm-exit
> +      declare -a argsArray=()
> +      concatTo argsArray origArgs
> +      $origBuilder "''${argsArray[@]}"

Uhm... I even tested this, and it built fine. But you are right - this throws the warning you mention, but then doesn't break execution...

... which indicates a different problem in the scripts here: They don't set something along the lines of `set -euo pipefail`.

Once I add that, it also breaks with `local`.
