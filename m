From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/nvidia: relax conditions eager loading nvidia-uvm
Date: Thu, 17 Apr 2025 22:58:00 +0000
Message-ID: <398355.rc2049736074@nixpkgs.nixlore.dev>
In-Reply-To: <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
References: <398355@nixpkgs.nixlore.dev> <398355.patch.419e4d1822f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398355#discussion_r2049736074
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -343,14 +343,25 @@ in
> [...]
> +            # Exception is the open-source kernel module failing to load nvidia-uvm using softdep
> +            # for unknown reasons.
> +            # It affects CUDA: https://github.com/NixOS/nixpkgs/issues/334180
> +            # Previously nvidia-uvm was explicitly loaded only when xserver was enabled:
> +            # https://github.com/NixOS/nixpkgs/pull/334340/commits/4548c392862115359e50860bcf658cfa8715bde9
> +            # We are now loading the module eagerly for all users because it affects headless systems too.
> +            # If ordering issues are discovered (i.e. if nvidia-uvm gets loaded to early), we would need
> +            # to refactor the hardware.nvidia module, distangling it from services.xserver.

Was only meant to show there is at least a bruteforce way forward. The good solution would be to find out (1) why the ordering on Azure was wrong, and (2) why softdep doesn't work with the open driver.
