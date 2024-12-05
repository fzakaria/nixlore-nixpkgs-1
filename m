From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Thu, 05 Dec 2024 09:33:25 +0000
Message-ID: <317026.rc1870996055@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866866376@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866866376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1870996055
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder.rs b/pkgs/by-name/in/install-grub-ng/src/builder.rs
> @@ -0,0 +1,153 @@
> [...]
> +
> +    grub_boot: Grub,
> +    grub_store: Option<Grub>,
> +
> +    default_config: &'conf Path,
> +    pub copied: HashSet<PathBuf>,
> +
> +    dry_run: bool,

I've been thinking about it and I think fs wrappers are not really enough since it also runs a lot of extra logic (e.g. running os-prober) when not in dry run mode
