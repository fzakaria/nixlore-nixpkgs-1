From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 06:44:51 +0000
Message-ID: <344325.rc1774597200@nixpkgs.nixlore.dev>
In-Reply-To: <344325.rc1774261731@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.rc1774261731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1774597200
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -63,6 +63,11 @@ let
>    GO111MODULE = "on";
>    GOTOOLCHAIN = "local";
>  
> +  # When building PIE binaries for Linux, we must set CGO_ENABLED and enable external linking.
> +  # Otherwise the emitted binary still depends on ld.so but at wrong path
> +  linuxGnuPie = builtins.elem "pie" stdenv.cc.bintools.defaultHardeningFlags

That being sad on musl we now would add the flag twice:

```
    if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
        export GOFLAGS="-buildmode=pie $GOFLAGS"
    fi
```

So maybe we should drop or adapt this.
