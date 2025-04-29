From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Tue, 29 Apr 2025 15:29:05 +0000
Message-ID: <402787.rc2066827775@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2066713962@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2066713962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2066827775
X-GitHub-Login: wegank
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

https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5 has been fixed, I think we can drop these lines as well.
