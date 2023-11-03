From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Fri, 03 Nov 2023 15:59:55 +0000
Message-ID: <265024.rc1381920817@nixpkgs.nixlore.dev>
In-Reply-To: <265024.patch.fcb19bae00e9@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.patch.fcb19bae00e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1381920817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -35,13 +36,25 @@ stdenv.mkDerivation rec {
> [...]
> +    cargo build \
> +      --target ${rust.envVars.rustHostPlatformSpec} \
> +      --release \
> +      -p deltachat-repl \
> +      --frozen \
> +      -j $NIX_BUILD_CORES \
> +      -Z unstable-options --out-dir $bin/bin/
> +  '';

```suggestion
  cargoBuildFlags = [ "-p" "deltachat-repl" ];

  preBuild = ''
    cargoBuildHook
    cargoBuildFlags=
  '';
```
