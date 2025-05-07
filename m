From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Wed, 07 May 2025 01:03:10 +0000
Message-ID: <402787.rc2076604267@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2076428803@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2076428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2076604267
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

S390x support of webrtc-audio-processing is in the newest git repo but have not released yet. Maybe we could change this in the next release.
