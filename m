From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 12:33:10 +0000
Message-ID: <317026.rc1957315239@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1957306217@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1957306217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957315239
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/grub.rs b/pkgs/by-name/in/install-grub-ng/src/grub.rs
> @@ -0,0 +1,305 @@
> [...]
> +		let mut best = Self::default();
> +		let mount_info = BufReader::new(fs::File::open("/proc/self/mountinfo")?);
> +
> +		for line in mount_info.lines() {
> +			let line = line?;
> +
> +			let mut fields = line.split(' ');
> +			let Some(mount_point) = fields.nth(4).map(Path::new) else {

Do they always use octal escapes and never other escape formats (e.g. hexadecimal escapes)?
