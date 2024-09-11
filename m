From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Wed, 11 Sep 2024 00:54:49 +0000
Message-ID: <328873.rc1752977588@nixpkgs.nixlore.dev>
In-Reply-To: <328873.rc1749767581@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.rc1749767581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1752977588
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ++ lib.optional xenSupport xen-slim
> +    ++ lib.optional (!legacyKVM) libkvmi
> +    ++ lib.optional withVMIFS fuse;
> +
> +  configureFlags =
> +    lib.optional (!xenSupport) "--disable-xen"
> +    ++ lib.optional legacyKVM "--enable-kvm-legacy"
> +    ++ lib.optional withVMIFS "--enable-vmifs";

Thanks for hanging in there! Changes addressed.
