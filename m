From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Tue, 18 Jun 2024 10:01:34 +0000
Message-ID: <319865.rc1644189674@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1643310777@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1643310777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1644189674
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];
> +
> +    hardware.opengl = lib.mkIf cfg.opencl.enable {
> +      enable = lib.mkDefault true;
> +      extraPackages = [
> +        pkgs.rocmPackages.clr
> +        pkgs.rocmPackages.clr.icd

I think we can use `mkRenamedOption` then, if someone decides to add more options under the ROCM.

Let's not clutter the PR and expand the scope beyond what's it supposed to.
