From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fstl: 0.9.4 -> 0.10.0
Date: Fri, 08 Dec 2023 08:42:42 +0000
Message-ID: <264257.rc1420110449@nixpkgs.nixlore.dev>
In-Reply-To: <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
References: <264257@nixpkgs.nixlore.dev> <264257.patch.a4cf0ccd5126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264257#discussion_r1420110449
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fstl/default.nix b/pkgs/applications/graphics/fstl/default.nix
> @@ -1,34 +1,26 @@
> [...]
> -    qmake qt/fstl.pro
> -  '';
> +  buildInputs = [ cmake ];
>  
>    postInstall = lib.optionalString stdenv.isDarwin ''
>      mkdir -p $out/Applications
>      mv fstl.app $out/Applications
>    '';

```suggestion
  installPhase = lib.optionalString stdenv.isDarwin ''
    runHook preInstall

    mkdir -p $out/Applications
    mv fstl.app $out/Applications

    runHook postInstall
  '';
```

Since we now use cmake, it runs `make install` in the installPhase by default.

```
fstl-aarch64-darwin> [100%] Linking CXX executable fstl.app/Contents/MacOS/fstl
fstl-aarch64-darwin> [100%] Built target fstl
fstl-aarch64-darwin> installing
fstl-aarch64-darwin> install flags: -j8 SHELL=/nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash install
fstl-aarch64-darwin> make: *** No rule to make target 'install'.  Stop.
error: build of '/nix/store/x2xaf9ksm5hfvd4njn6q5pyibixfdcsy-fstl-0.10.0.drv' on 'ssh-ng://natsukium@mikumi' failed: builder for '/nix/store/x2xaf9ksm5hfvd4njn6q5pyibixfdcsy-fstl-0.10.0.drv' failed with exit code 2;
```
