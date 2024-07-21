From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: deprecate
Date: Sun, 21 Jul 2024 10:46:40 +0000
Message-ID: <328876.rc1685708311@nixpkgs.nixlore.dev>
In-Reply-To: <328876.patch.b6c7f1bfd657@nixpkgs.nixlore.dev>
References: <328876@nixpkgs.nixlore.dev> <328876.patch.b6c7f1bfd657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328876#discussion_r1685708311
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
> @@ -289,4 +289,6 @@ lib.warnIf (buildFlags != "" || buildFlagsArray != "")
>    "`buildFlags`/`buildFlagsArray` are deprecated and will be removed in the 24.11 release. Use the `ldflags` and/or `tags` attributes instead"
>  lib.warnIf (builtins.elem "-buildid=" ldflags) "`-buildid=` is set by default as ldflag by buildGoModule"
>  lib.warnIf (builtins.elem "-trimpath" GOFLAGS) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
> +lib.warn '''buildGoModule' is deprecated and will be removed for the 25.05 release.

```suggestion
lib.warn '''buildGoPackage' is deprecated and will be removed for the 25.05 release.
```
