From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sat, 19 Oct 2024 08:01:01 +0000
Message-ID: <317026.rc1807236537@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1759875963@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1759875963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1807236537
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/entries.rs b/pkgs/by-name/in/install-grub-ng/src/builder/entries.rs
> @@ -0,0 +1,424 @@
> [...]
> +		let xen = if xen.exists() {
> +			Some((
> +				self.copy_to_kernels_dir(&xen)?,
> +				fs::read_to_string(path.join("xen-params")).unwrap_or_default(),
> +			))
> +		} else {
> +			None
> +		};

To be honest, I have no idea as I've never used Xen myself. It's probably a good idea to drop this as it is after all a direct port of a purportedly broken script
