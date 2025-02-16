From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 12:31:38 +0000
Message-ID: <317026.rc1957314945@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1957309501@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1957309501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957314945
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/appearance.rs b/pkgs/by-name/in/install-grub-ng/src/builder/appearance.rs
> @@ -0,0 +1,189 @@
> [...]
> +		} = &self.config;
> +
> +		let Some(splash_image) = splash_image else {
> +			return Ok(());
> +		};
> +
> +		let Some(ext) = splash_image.extension() else {
> +			bail!("Splash image has no extension - could not decide which module to load!")

I preferred `eyre` when I first wrote this, but I've since switched to anyhow — haven't gotten to porting this over yet.
