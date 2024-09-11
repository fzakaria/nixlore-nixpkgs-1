From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Wed, 11 Sep 2024 10:00:29 +0000
Message-ID: <339874.rc1753884570@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.7b69d089ca4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1753884570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +50,58 @@ in {
> [...]
> +            -q "$QUALITY" \
> +            -k "$CODEC" \
> +            -ac "$AUDIO_CODEC" \
> +            -a "$AUDIO_DEVICE" \
> +            -f "$FRAMERATE" \
> +            -r "$REPLAYDURATION" \
> +            -o "$OUTPUTDIR" \
> +            -df "$MAKEFOLDERS" \

Passing this through envs first and then using variables here is kinda ugly.
