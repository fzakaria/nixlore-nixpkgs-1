From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Sun, 13 Apr 2025 13:58:01 +0000
Message-ID: <398355.rc2041131351@nixpkgs.nixlore.dev>
In-Reply-To: <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev> <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#discussion_r2041131351
X-GitHub-Login: eljamm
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

We can remove the [part in the X11 section](https://github.com/NixOS/nixpkgs/blob/5fa505109481da78b5a3555b69e4168faf9c112f/nixos/modules/hardware/video/nvidia.nix#L648-L651), since we're setting it in the common section here, which will also apply to all other sections.
