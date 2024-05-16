From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 21:31:54 +0000
Message-ID: <311836.rc1604063974@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1604063974
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
> @@ -11,53 +12,12 @@ mkDerivation {
> [...]
> -    + lib.optionalString stdenv.isDarwin ''
> -      substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
> -        --replace '-Wl,--fatal-warnings' "" \
> -        --replace '-Wl,--warn-shared-textrel' ""
> +    make-rules.postPatch
> +    + ''
> +      # make needs this to pick up our sys make files
> +      appendToVar NIX_CFLAGS_COMPILE -D_PATH_DEFSYSPATH="$out/share/mk"

```suggestion
      appendToVar NIX_CFLAGS_COMPILE -D_PATH_DEFSYSPATH="$out/share/mk"
```
```suggestion
      appendToVar NIX_CFLAGS_COMPILE "-D_PATH_DEFSYSPATH=$out/share/mk"
```
