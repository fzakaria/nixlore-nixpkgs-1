From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 14 Jan 2025 22:39:15 +0000
Message-ID: <373201.rc1915705293@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912497863@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912497863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1915705293
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -359,6 +383,16 @@ in
> [...]
> +    system.extraSystemBuilderCmds = lib.mkIf (
> +      config.nixpkgs ? source
> +    ) "ln -s ${config.nixpkgs.source} $out/nixpkgs";
> +
> +    # Set nixpkgs in NIX_PATH if nix-channel is disabled
> +    nix.nixPath = lib.optional (
> +      config.nixpkgs ? source && !config.nix.channel.enable
> +    ) "nixpkgs=/run/current-system/nixpkgs";

Resolved

I cannot mark this thread as resolved actually on Github, so I'm commenting that this thread, that I created, is for me resolved
