From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardware/nvidia-container-toolkit: mount `nvidia-driver/share`
Date: Mon, 27 May 2024 22:34:53 +0000
Message-ID: <314840.rc1616418198@nixpkgs.nixlore.dev>
In-Reply-To: <314840.rc1616388961@nixpkgs.nixlore.dev>
References: <314840@nixpkgs.nixlore.dev> <314840.rc1616388961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314840#discussion_r1616418198
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -69,14 +69,16 @@
> [...]
>  
>      hardware.nvidia-container-toolkit.mounts = let
>        nvidia-driver = config.hardware.nvidia.package;
>      in (lib.mkMerge [
>        [{ hostPath = pkgs.addDriverRunpath.driverLink;
>           containerPath = pkgs.addDriverRunpath.driverLink; }
> +       { hostPath = "${lib.getLib nvidia-driver}/share";
> +         containerPath = "${lib.getLib nvidia-driver}/share"; }

Ah, I suppose that builds an LD_LIBRARY_PATH or an `ld.so.cache`.
Are you concerned nvidia-ctk might get confused about mounting both `${getLib nvidia-driver}/lib` and its parent `${getLib nvidia-driver}`?

We will be mounting complete store paths in the end, when we start handling the closure
