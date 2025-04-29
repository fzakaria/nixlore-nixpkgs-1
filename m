From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 17:23:52 +0000
Message-ID: <402787.rc2067014409@nixpkgs.nixlore.dev>
In-Reply-To: <402787.patch.5bbe55d514bb@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.patch.5bbe55d514bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2067014409
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      lib.intersectLists
> +        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
> +        (arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64)
> +        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
> +        (linux ++ windows ++ freebsd ++ netbsd ++ openbsd ++ darwin);
> +    # BE platforms are unsupported
> +    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/31
> +    badPlatforms = lib.platforms.bigEndian;

```suggestion
```

Also resolved upstream.
