From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 02:06:48 +0000
Message-ID: <330049.rc1692403868@nixpkgs.nixlore.dev>
In-Reply-To: <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.patch.ed18fab640e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1692403868
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  env.NIX_CFLAGS_COMPILE = "-I${src}/${hostPlatform.linuxArch}";
> +  makeFlags = [
> +    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +    "-j"

```suggestion
```

Isn't it automatically set by Nixpkgs?
