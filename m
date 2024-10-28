From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl5750dw: init at 3.5.1-1
Date: Mon, 28 Oct 2024 01:31:33 +0000
Message-ID: <277781.rc1818265632@nixpkgs.nixlore.dev>
In-Reply-To: <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
References: <277781@nixpkgs.nixlore.dev> <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277781#discussion_r1818265632
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl5750dw/package.nix b/pkgs/by-name/mf/mfcl5750dw/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    url = "https://download.brother.com/welcome/dlf102613/mfcl5750dwlpr-${version}.i386.deb";
> +    sha256 = "b1b9c1f9ae8522a65fdd2db1e760aed835807ba593d001ac5471635a157cd1f1";
> +  };
> +
> +  unpackPhase = ''
> +    dpkg-deb -x $src .
> +    dpkg-deb -x $lpr_src .
> +  '';

```suggestion
  srcs = [
    (fetchurl {
      name = "mfcl5750dwcupswrapper";
      url = "https://download.brother.com/welcome/dlf102614/mfcl5750dwcupswrapper-${version}.i386.deb";
      sha256 = "afe6d18e17d26348f3b8a4f9a003107984940c429a7dd193054303a21f5e65b5";
    })
    (fetchurl {
      name = "mfcl5750dwlpr";
      url = "https://download.brother.com/welcome/dlf102613/mfcl5750dwlpr-${version}.i386.deb";
      sha256 = "b1b9c1f9ae8522a65fdd2db1e760aed835807ba593d001ac5471635a157cd1f1";
    })
  ];
  unpackPhase = ''
    runHook preUnpack
    for src in $srcs; do
      dpkg-deb -x $src .
    done
    runHook postUnpack
  '';
```
