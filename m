From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Sun, 13 Apr 2025 21:51:14 +0000
Message-ID: <398355.rc2041220211@nixpkgs.nixlore.dev>
In-Reply-To: <398355.rc2041131351@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev> <398355.rc2041131351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#discussion_r2041220211
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -343,14 +343,20 @@ in
> [...]
>              # after `nvidia` kernel module is loaded and `udev` rules are applied.
>              extraModprobeConfig = ''
>                softdep nvidia post: nvidia-uvm
>              '';
> +
> +            # Exception is the open-source kernel module failing to load nvidia-uvm using softdep,
> +            # for unknown reasons.
> +            # This breaks CUDA: https://github.com/NixOS/nixpkgs/issues/334180

Damn, I thought this was already handled before! https://github.com/NixOS/nixpkgs/pull/334340
