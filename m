From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Tue, 13 May 2025 13:49:33 +0000
Message-ID: <405919.rc2086880530@nixpkgs.nixlore.dev>
In-Reply-To: <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev> <405919.patch.0a8bcd4699c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#discussion_r2086880530
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -99,11 +105,13 @@ buildGoModule rec {
> [...]
>    postInstall =
>      ''
> -      wrapProgram $out/bin/nvidia-container-runtime-hook \
> -        --prefix PATH : ${libnvidia-container}/bin
> -
>        mkdir -p $tools/bin
> -      mv $out/bin/{nvidia-cdi-hook,nvidia-container-runtime.cdi,nvidia-container-runtime-hook,nvidia-container-runtime.legacy} $tools/bin
> +      mv $out/bin/{nvidia-cdi-hook,nvidia-container-runtime,nvidia-container-runtime.cdi,nvidia-container-runtime-hook,nvidia-container-runtime.legacy} $tools/bin

In future refactors you might find `moveToOutput` from `multiple-outputs.sh` helpful
