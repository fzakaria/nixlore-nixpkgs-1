From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdgpu: add kernelModule.patches option
Date: Mon, 23 Jun 2025 11:53:38 +0000
Message-ID: <321663.rc2161436169@nixpkgs.nixlore.dev>
In-Reply-To: <321663.patch.49ad61abf3f7@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev> <321663.patch.49ad61abf3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663#discussion_r2161436169
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -39,10 +34,58 @@ in
> [...]
> +        installing the `amdgpu` kernelModule into the initrd; making it
> +        available in stage 1 of the boot process.
> +
> +        This allows for an earlier modeset to apply the preferred resolution in
> +        the beginning of the initramfs phase rather than after it.
> +      '';
> +
> +      patches = lib.mkOption {

`hardware.amdgpu.modulePatches` can be used while keeping the current structure.
