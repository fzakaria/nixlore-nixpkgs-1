From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Thu, 05 Sep 2024 21:44:28 +0000
Message-ID: <339874.rc1746191070@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1746191070
X-GitHub-Login: dec05eba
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

pactl is no longer needed to use the default audio output device, the string "default_output" can now be used (this has also been fixed in the upstream systemd service file).
If you set AUDIO_DEVICE default value to default_output on line 66 then this line can be changed to -a "$AUDIO_DEVICE".
The above -a "$AUDIO" also doesn't do anything in this case so it can be removed.
