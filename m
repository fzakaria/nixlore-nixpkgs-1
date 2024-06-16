From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix version script with lld 17+
Date: Sun, 16 Jun 2024 06:40:06 +0000
Message-ID: <319976.rc1641635418@nixpkgs.nixlore.dev>
In-Reply-To: <319976.rc1641598643@nixpkgs.nixlore.dev>
References: <319976@nixpkgs.nixlore.dev> <319976.rc1641598643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319976#discussion_r1641635418
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
> @@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
>      url = "https://gitlab.freedesktop.org/libbsd/libbsd.git";
>    };
>  
> +   # Fix undefined reference errors with version script under LLVM.
> +  NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--undefined-version";

yeah, looking at `nix derivation show -f '<nixpkgs>' libbsd`
```json
{
  "/nix/store/y8j0bsyifw08sqsdnrz3djk1rwdjqn4y-libbsd-0.11.8.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "dev": "/nix/store/hrv0rl13qlmqic54mhzv98wllqvj6zkk-libbsd-0.11.8-dev",
      "doCheck": "1",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "man": "/nix/store/jz2nrn8gncqcwgg9f1f9lrfjlbxxqhbr-libbsd-0.11.8-man",
      "mesonFlags": "",
      "name": "libbsd-0.11.8",
      "nativeBuildInputs": "/nix/store/2bx07vad8gfbs8kdsx0ylxhla715ay7x-autoreconf-hook",
      "out": "/nix/store/p222av5bbv60iq8pya7bh7rx0rx9gaxx-libbsd-0.11.8",
      "outputs": "out dev man",
      "patches": "",
      "pname": "libbsd",
      "propagatedBuildInputs": "/nix/store/2bvbxxq8vzq6lis903p8zmkngsxppmkv-libmd-1.1.0",
      "propagatedNativeBuildInputs": "",
      "src": "/nix/store/593j9841lbyrb5m0iggdxr7h2bys21dj-libbsd-0.11.8.tar.xz",
      "stdenv": "/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "version": "0.11.8"
    },
    "inputDrvs": {
      "/nix/store/5nj0j17h95qfrv1h36y9h6inln166hz4-libmd-1.1.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/h37ch3ni4p03imz19nwnqijhr65s8vlq-autoreconf-hook.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/hj2f0byx1ikcbp13j6i2bnba6lpxfbca-bash-5.2p26.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/m0a1cy1jfbcqss7x4l8jwx8zh54p3k91-libbsd-0.11.8.tar.xz.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/panbw08d4yffvkwkl7fpa2k051sjwpz0-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "libbsd-0.11.8",
    "outputs": {
      "dev": {
        "path": "/nix/store/hrv0rl13qlmqic54mhzv98wllqvj6zkk-libbsd-0.11.8-dev"
      },
      "man": {
        "path": "/nix/store/jz2nrn8gncqcwgg9f1f9lrfjlbxxqhbr-libbsd-0.11.8-man"
      },
      "out": {
        "path": "/nix/store/p222av5bbv60iq8pya7bh7rx0rx9gaxx-libbsd-0.11.8"
      }
    },
    "system": "x86_64-linux"
  }
}
```
 shows that {cmake,configure,meson}Flags exist and are empty strings -- also shows they are all under `env` which i guess is why adding an empty `env = {};` doesn't cause a rebuild.

BTW the change is still using `env.LDFLAGS` and not `configureFlags`
