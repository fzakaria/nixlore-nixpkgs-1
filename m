From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sat, 05 Oct 2024 17:26:09 +0000
Message-ID: <343038.rc1788649780@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1788649780
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  makeFlags = kernel.makeFlags ++ [
> +    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  buildFlags = [ "modules" ];

Is this necessary? At the top of the patched Makefile, we define the `default` phony rule, so a plain `make` call (which is what happens here) executes the build rule by default.
