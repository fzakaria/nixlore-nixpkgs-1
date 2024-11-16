From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 15:53:42 +0000
Message-ID: <354535.rc1845011266@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845011266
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

AFAICT, this is only of theoretical relevance, it will take "a while" until we support nix/store paths with spaces, for args/origArgs to need to support them. Still a good change to have, I guess.

nit:

```suggestion
      local -a argsArray=()
      concatTo argsArray origArgs
      $origBuilder "''${argsArray[@]}"
```
