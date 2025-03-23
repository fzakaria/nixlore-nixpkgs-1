From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system touch binary
Date: Sun, 23 Mar 2025 19:16:44 +0000
Message-ID: <392266.rc2009204075@nixpkgs.nixlore.dev>
In-Reply-To: <392266.rc2009053699@nixpkgs.nixlore.dev>
References: <392266@nixpkgs.nixlore.dev> <392266.rc2009053699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392266#discussion_r2009204075
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -95,7 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postPatch =
> -    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    ''
> +      substituteInPlace Libraries/pbxbuild/Sources/Tool/TouchResolver.cpp \
> +        --replace-fail "/usr/bin/touch" "touch"

Yeah, I tried this in my initial attempt but it failed as `coreutils` isn't available:

```
error: output '/nix/store/nd93h04pbjshi2mnxkpw6i2r1vw04pcm-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/g6g4qcgmxyschxhmsprsscg9kiz8bnrl-gmp-with-cxx-6.3.0
         /nix/store/jvadgs0cjn4zbinfn2y3rz8fd4ppramm-coreutils-9.6
         /nix/store/v6wk45fap70cgcw88x4ilzkiwzhwq6r0-bootstrap-tools
```
