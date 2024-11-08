From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 08 Nov 2024 17:29:54 +0000
Message-ID: <354535.rc1834804634@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1834804634
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -203,8 +205,8 @@ rec {
>      if test -n "$origBuilder" -a ! -e /.debug; then
>        exec < /dev/null
>        ${coreutils}/bin/touch /.debug
> -      $origBuilder $origArgs
> -      echo $? > /tmp/xchg/in-vm-exit
> +      $origBuilder ''${origArgs[*]}

I hope to preserve spaces in `args` when `__structuredAttrs = true`.

```suggestion
      declare -a argsArray=()
      concatTo argsArray origArgs
      $origBuilder "''${argsArray[@]}"
```

BTW, should we quote `$origBuilder`?
