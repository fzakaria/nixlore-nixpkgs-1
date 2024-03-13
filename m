From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 06:01:35 +0000
Message-ID: <291305.rc1522573437@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522573437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake gtest ] ++ lib.optional nvidia addOpenGLRunpath;
> +
> +  buildInputs = with lib; [ ncurses udev ]
> +    ++ optional nvidia cudatoolkit
> +    ++ optional needDrm libdrm
> +  ;

I don't like this formatting, and I don't remember the rules now that https://github.com/NixOS/rfcs/pull/166 is merged, but I'm pretty sure that this should be formatted to:

```suggestion
  nativeBuildInputs = [
    cmake
    gtest
  ] ++ lib.optionals nvidia [
    addOpenGLRunpath
  ];

  buildInputs = [
    ncurses
    udev
  ] ++ lib.optional nvidia [
    cudatoolkit
  ] ++ optional needDrm [
    libdrm
  ];
```
