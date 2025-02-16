From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 12:32:11 +0000
Message-ID: <317026.rc1957315023@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1957311044@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1957311044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957315023
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/grub.rs b/pkgs/by-name/in/install-grub-ng/src/grub.rs
> @@ -0,0 +1,305 @@
> [...]
> +				bail!("Device not found in mountinfo entry: {line}")
> +			};
> +			let Some(mut super_options) = fields.next().map(|s| s.split(',')) else {
> +				bail!("Super options not found in mountinfo entry: {line}")
> +			};
> +
> +			// Skip the bind-mount for the Nix store.
> +			if mount_point == store_dir && super_options.any(|s| s == "rw") {

Ah, that makes *so* much sense actually. I was confused by this as well xD
