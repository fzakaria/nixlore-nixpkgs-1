From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: 14.0 -> 14.1
Date: Fri, 26 Jul 2024 14:28:18 +0000
Message-ID: <330069.rc1693175989@nixpkgs.nixlore.dev>
In-Reply-To: <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
References: <330069@nixpkgs.nixlore.dev> <330069.patch.43fb06aa9299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330069#discussion_r1693175989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
> @@ -20,16 +21,23 @@ let
> [...]
> +
>    postPatch =
>      ''
> -      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" "$BSDSRCDIR/libexec/rc/Makefile" --replace-fail /etc $out/etc
> -      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" --replace-fail /var $out/var
> +      substituteInPlace "$BSDSRCDIR/libexec/rc/Makefile" --replace-fail /etc $out/etc
> +      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" --replace-fail /etc $services/etc
> +      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" --replace-fail /var $services/var

```suggestion
      substituteInPlace "$BSDSRCDIR/libexec/rc/rc.d/Makefile" \
        --replace-fail /etc $services/etc \
        --replace-fail /var $services/var
```
