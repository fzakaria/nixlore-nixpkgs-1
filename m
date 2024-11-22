From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 03:01:26 +0000
Message-ID: <357717.rc1853221485@nixpkgs.nixlore.dev>
In-Reply-To: <357717.patch.1c07d9209955@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.patch.1c07d9209955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1853221485
X-GitHub-Login: JManch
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

Sorry for the hassle but after looking at the intention of the original PR #337520, it probably makes more sense to do `rm --recursive --force /var/cache/frigate/*` since frigate also makes a `preview_frames` dir. Thanks!
