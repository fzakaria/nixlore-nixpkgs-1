From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: 0.0.28 -> 0.0.29
Date: Sat, 27 Jul 2024 21:21:40 +0000
Message-ID: <321117.rc1694019280@nixpkgs.nixlore.dev>
In-Reply-To: <321117.rc1693626830@nixpkgs.nixlore.dev>
References: <321117@nixpkgs.nixlore.dev> <321117.rc1693626830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321117#discussion_r1694019280
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -64,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # `libxml2' provides `xmllint', needed at build-time and run-time.
>    # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
>    nativeBuildInputs = [
> +    autoreconfHook

I wonder what system it fails the eval on and what attribute it is. All I try seems to work when merged to current `staging`:

```
$ for system in {x86_64,aarch64}-{linux,darwin}; do nix-instantiate -A xmlto --argstr system $system; done

/nix/store/gj6j9jycnvv2iz9n0byxmci36h4h7i8m-xmlto-0.0.29.drv
/nix/store/6263sr6ngy3gmqgqngjaksijjcdkyix0-xmlto-0.0.29.drv
/nix/store/645lhdwl34dnswlbnz12nfx71ir9ppb0-xmlto-0.0.29.drv
/nix/store/6xzlr847gmiw8kq54njdwkws40dwb0rb-xmlto-0.0.29.drv
```
