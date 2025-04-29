From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 14:34:56 +0000
Message-ID: <402787.rc2066713962@nixpkgs.nixlore.dev>
In-Reply-To: <402787.r2803936310@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.r2803936310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066713962
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_2/package.nix b/pkgs/by-name/we/webrtc-audio-processing_2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    abseil-cpp
> +  ];
> +
> +  env = lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
> +    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
> +    NIX_CFLAGS_COMPILE = "-msse2";

While it is prolific in nixpkgs, using NIX_CFLAGS_COMPILE is an anti-pattern as it smuggles options past the build system, in this case Meson. This can result in broken or non-composable packages.

Instead just pass options to Meson and let it deal with it. With Meson you can use config flags or envvars.

1. [Pass additional `mesonFlags`](https://mesonbuild.com/Builtin-options.html#compiler-options) `c_args` and `cpp_args`
2. [Use CFLAGS and CXXFLAGS](https://mesonbuild.com/Reference-tables.html#compiler-and-linker-flag-environment-variables)

Also, optionally and just as a side-note, there is a little helper in lib for meson options. For example:
```nix
let inherit (lib.strings) mesonOption; in
mesonOption "neon" "disabled"
```
