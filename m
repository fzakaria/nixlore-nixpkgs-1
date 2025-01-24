From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ycmd: correct gopls package and link path
Date: Fri, 24 Jan 2025 06:59:04 +0000
Message-ID: <352222.rc1928173031@nixpkgs.nixlore.dev>
In-Reply-To: <352222.patch.852e6fd7234e@nixpkgs.nixlore.dev>
References: <352222@nixpkgs.nixlore.dev> <352222.patch.852e6fd7234e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352222#discussion_r1928173031
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -80,10 +80,10 @@ stdenv.mkDerivation {
> [...]
>      ln -sf ${godef}/bin/godef $TARGET
> -  '' + lib.optionalString withGotools ''
> -    TARGET=$out/lib/ycmd/third_party/go/src/golang.org/x/tools/cmd/gopls
> +  '' + lib.optionalString withGopls ''
> +    TARGET=$out/lib/ycmd/third_party/go/bin
>      mkdir -p $TARGET
> -    ln -sf ${gotools}/bin/gopls $TARGET
> +    ln -sf ${gopls}/bin/gopls $TARGET

```suggestion
    ln -sf ${lib.getExe gopls} $TARGET
```
