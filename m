From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sun, 06 Oct 2024 14:37:41 +0000
Message-ID: <343038.rc1789114752@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1789114752
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  hardeningDisable = [ "pic" ];
> +
> +  makeFlags = kernel.makeFlags ++ [
> +    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +    "ccflags-y+=-Wno-error=incompatible-pointer-types"

```suggestion

```
This should be unneeded since:
https://github.com/BeardOverflow/msi-ec/commit/a42a91536852c5508d6dd62b2172c55ee9d7edf8
