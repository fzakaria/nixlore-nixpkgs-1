From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cubeb: update, modernize, remove lazy loading
Date: Sat, 24 May 2025 23:53:37 +0000
Message-ID: <410640.rc2106038354@nixpkgs.nixlore.dev>
In-Reply-To: <410640.patch.4291c6f20f44@nixpkgs.nixlore.dev>
References: <410640@nixpkgs.nixlore.dev> <410640.patch.4291c6f20f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410640#discussion_r2106038354
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
> @@ -2,85 +2,80 @@
> [...]
>      cmake
>      pkg-config
>    ];
>  
> -  buildInputs = [ speexdsp ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) backendLibs;
> +  buildInputs =
> +    [ speexdsp ]
> +    ++ lib.optional alsaSupport alsa-lib

Dropping `backendLibs` makes sense given the changes in this PR, but I'd love to avoid the loss of domain knowledge. Maybe something like

```suggestion
    # These inputs are commonly lazy-loaded with dlopen, but this is not the case for this package.
    # If your package builds a vendored cubeb please make sure to include these.
    ++ lib.optional alsaSupport alsa-lib
```
