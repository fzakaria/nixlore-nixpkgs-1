From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Sat, 10 May 2025 04:09:49 +0000
Message-ID: <402787.rc2082809661@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2076428803@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2076428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2082809661
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pkgConfigModules = [ "webrtc-audio-processing-2" ];
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fzdslr ];
> +    platforms =
> +      with lib.platforms;
> +      lib.intersectLists
> +        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
> +        (arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64)

> Setting it to all will cause `availableOn` checks to pass on unsupported platforms, breaking builds on those platforms. We should absolutely not be setting platforms to all when we know better.

Rollbacked.
