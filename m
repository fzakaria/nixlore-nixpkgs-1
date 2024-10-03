From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Thu, 03 Oct 2024 12:43:45 +0000
Message-ID: <344665.rc1786157005@nixpkgs.nixlore.dev>
In-Reply-To: <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1786157005
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -421,12 +421,21 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
>  
>    enableParallelBuilding = true;
>  
> -  hardeningDisable = [ "bindnow" "format" "fortify" "stackprotector" "pic" "pie" ];
> +  # These hardening features don't do any good for the kernel. The kernel takes care of its own
> +  # hardening.
> +  hardeningDisable = [ "all" ];

Is this change still necessary, now that unwrapped LLD is being used?  If not, I'd like it to be a separate PR.
