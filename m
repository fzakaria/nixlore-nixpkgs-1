From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vapoursynth-{eedi3,nnedi3cl,nnedi3,znedi3}: init
Date: Fri, 09 Aug 2024 19:48:55 +0000
Message-ID: <332285.rc1712065348@nixpkgs.nixlore.dev>
In-Reply-To: <332285.patch.c15cc06900fd@nixpkgs.nixlore.dev>
References: <332285@nixpkgs.nixlore.dev> <332285.patch.c15cc06900fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332285#discussion_r1712065348
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-znedi3/package.nix b/pkgs/by-name/va/vapoursynth-znedi3/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    rm -rf vsxx/vapoursynth
> +    ln -s ${vapoursynth}/include/vapoursynth vsxx/vapoursynth
> +  '';
> +
> +  makeFlags =
> +    [ "NNEDI3_WEIGHTS_PATH=$(out)/share/nnedi3_weights.bin" ]

Apologies. My original suggestion was incorrect. This should however work:

```suggestion
    [ "CPPFLAGS=-DNNEDI3_WEIGHTS_PATH='\"$(out)/share/nnedi3/nnedi3_weights.bin\"'" ]
```
