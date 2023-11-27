From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Set SidebandSocketPath to a user-writable path in `/run`
Date: Mon, 27 Nov 2023 19:08:49 +0000
Message-ID: <270465.rc1406627934@nixpkgs.nixlore.dev>
In-Reply-To: <270465.patch.29a46d280270@nixpkgs.nixlore.dev>
References: <270465@nixpkgs.nixlore.dev> <270465.patch.29a46d280270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270465#discussion_r1406627934
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -394,6 +394,9 @@ in {
>              modules = [nvidia_x11.bin];
>              display = !offloadCfg.enable;
>              deviceSection =
> +              ''
> +                Option "SidebandSocketPath" "/run/nvidia-xdriver/"

Did you verify that this works as intended? The name of the option suggests it expects a full socket path, not a directory.
