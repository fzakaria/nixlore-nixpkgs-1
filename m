From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Thu, 05 Sep 2024 22:24:48 +0000
Message-ID: <339874.rc1746225701@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1746191070@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1746191070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1746225701
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +40,66 @@ in {
> [...]
> +            -v no \
> +            -w "$WINDOW" \
> +            -c "$CONTAINER" \
> +            -q "$QUALITY" \
> +            -k "$CODEC" \
> +            -ac "$AUDIO_CODEC" \
> +            -a "$AUDIO" \
> +            -a "''${AUDIO_DEVICE:-$(${lib.getExe' pkgs.pulseaudio "pactl"} get-default-sink).monitor}" \

Thanks for the review!
