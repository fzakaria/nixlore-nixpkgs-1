From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 12:02:12 +0000
Message-ID: <317026.rc1957309501@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957309501
X-GitHub-Login: Shados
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

Given you're using `eyre`1 and returning its `Result` type already, you can avoid these rather verbose `Option` matches and replace them with this arguably more readable construct, converting the `Option` to a `Result` with error context and opening it with the try operator:
```rust
let ext = splash_image.extension().ok_or_eyre("Splash image has no extension - could not decide which module to load!")?;
```
1: Also, what's the motivation for using `eyre` instead of just `anyhow`?
