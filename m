From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 22 Nov 2024 19:04:21 +0000
Message-ID: <354535.rc1854517184@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1845011266@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1845011266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1854517184
X-GitHub-Login: Ma27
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

I think the one missing piece here is to quote `$origBuilder`. Done that.
