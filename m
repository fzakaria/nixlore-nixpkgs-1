From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sat, 14 Sep 2024 22:32:11 +0000
Message-ID: <317026.rc1759875963@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1759875963
X-GitHub-Login: SigmaSquadron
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

Has the Xen stuff been tested against #324911? The Perl implementation was broken so we simply dropped BIOS support there.

To be clear, supporting Xen is not a blocker for this PR, but if this code doesn't work, it shouldn't clutter the script.
