From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 12:11:21 +0000
Message-ID: <317026.rc1957311044@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957311044
X-GitHub-Login: Shados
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

I believe it should be checking `mount_options` rather than `super_options` here, as the latter is *always* going to contain `rw`, for both the bind mount and non-bind mount, at least on the systems I've checked.

That would also explain why `mount_options` appears to be unused in the Perl version: they accidentally used the wrong variable here. Although I guess that never mattered enough to cause a bug in practice, or at least not one that anyone tracked down...
