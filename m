From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luna-base: init at 1.0.0
Date: Sun, 26 Jan 2025 17:12:01 +0000
Message-ID: <360984.rc1929823193@nixpkgs.nixlore.dev>
In-Reply-To: <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
References: <360984@nixpkgs.nixlore.dev> <360984.patch.9a4e56a6bd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360984#discussion_r1929823193
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luna-base/package.nix b/pkgs/by-name/lu/luna-base/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    fftw
> +  ];
> +

```suggestion
  makeFlags = [
    "CXX=${stdenv.cc.targetPrefix}c++"
    "LD=${stdenv.cc.targetPrefix}ld"
  ];
```
Otherwise the package will not cross-compile, or build with a compiler other than GCC. (e.g. `luna-base.override { stdenv = clangStdenv; }`)
