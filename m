From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 10:18:05 +0000
Message-ID: <357717.rc1853681383@nixpkgs.nixlore.dev>
In-Reply-To: <357717.rc1853221485@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.rc1853221485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1853681383
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -510,26 +551,35 @@ in
> [...]
> +      ] ++ optionals (!stdenv.hostPlatform.isAarch64) [
>          # not available on aarch64-linux
>          intel-gpu-tools
>        ];
>        serviceConfig = {
> -        ExecStartPre = "-rm /var/cache/frigate/*.mp4";
> +        ExecStartPre = pkgs.writeShellScript "frigate-clear-cache" ''
> +          rm --force /var/cache/frigate/*.mp4

My reasoning for the `*.mp4` filter was that the model_cache of the e.g. OpenVino files are also placed there. But yeah, it's a "cache" folder and the official Docker container from Frigate also wipe them on every start. So we should be good using your command.
