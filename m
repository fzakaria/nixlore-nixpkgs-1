From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Fri, 07 Mar 2025 13:11:04 +0000
Message-ID: <369345.rc1985037506@nixpkgs.nixlore.dev>
In-Reply-To: <369345.rc1900319599@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev> <369345.rc1900319599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345#discussion_r1985037506
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  preConfigure = ''
> +    cd Src/
> +  '';

@pluiedev Does `sourceRoot` work with `fetchurl`?

I get

```
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/35r6r72ssji5ri2ki3bw692mzdm8yl0m-veroroute-2.39.tar.gz
       > source root is veroroute-2.39.tar.gz/Src
       > chmod: cannot access 'veroroute-2.39.tar.gz/Src': No such file or directory
```

https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot says

> For example, if you want your build to start in a sub-directory inside your sources, and you are using `fetchzip`-derived src (like `fetchFromGitHub` or similar), you need to set sourceRoot = "${src.name}/my-sub-directory".

Maybe `fetchurl` is not `fetchzip`-derived?

I tried with

```nix
sourceRoot = "${finalAttrs.src.name}/Src";
```
