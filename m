From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 13:22:15 +0000
Message-ID: <402787.rc2066388909@nixpkgs.nixlore.dev>
In-Reply-To: <402787.r2803441181@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.r2803441181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066388909
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing_2/package.nix b/pkgs/by-name/we/webrtc-audio-processing_2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  env = lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
> +    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
> +    NIX_CFLAGS_COMPILE = "-msse2";
> +  };
> +
> +  mesonFlags = lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled";
> +
> +  meta = with lib; {

Remove `with lib;` was also encouraged!

```nix
    license = lib.licenses.bsd3;
    platforms =
      intersectLists
        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
        (with lib.platforms; darwin ++ linux ++ windows ++ freebsd ++ netbsd ++ openbsd)
        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
        (with lib.platforms; arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64);
    # BE platforms are unsupported
    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
    badPlatforms = lib.platforms.bigEndian;
```
