From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] supercollider: build with wayland; various cleanup
Date: Tue, 13 May 2025 12:20:42 +0000
Message-ID: <406662.rc2086687019@nixpkgs.nixlore.dev>
In-Reply-To: <406662.patch.a74a616c9d43@nixpkgs.nixlore.dev>
References: <406662@nixpkgs.nixlore.dev> <406662.patch.a74a616c9d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406662#discussion_r2086687019
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6753,19 +6753,19 @@ with pkgs;
>      spidermonkey_128
>      ;
>  
> -  supercollider = libsForQt5.callPackage ../development/interpreters/supercollider {
> +  supercollider = libsForQt5.callPackage ../by-name/su/supercollider/package.nix {

CI vet fails due to:

```
- Because pkgs/by-name/su/supercollider exists, the attribute `pkgs.supercollider` must be defined like

    supercollider = callPackage ./../by-name/su/supercollider/package.nix { /* ... */ };

  However, in this PR, a different `callPackage` is used. See the definition in pkgs/top-level/all-packages.nix:6755:

    supercollider = libsForQt5.callPackage ../by-name/su/supercollider/package.nix {
      fftw = fftwSinglePrec;
    };
```

however there is precedent for `libsForQt5.callPackage ../by-name/…` already, so I think the check is perhaps lacking.
