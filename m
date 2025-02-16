From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 14:45:59 +0000
Message-ID: <317026.rc1957343338@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1957306217@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1957306217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957343338
X-GitHub-Login: Shados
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

Took a look at the kernel code generating the `mountinfo` pseudo-files, and [yep](https://www.kernel.org/doc/html/latest/filesystems/seq_file.html#formatted-output). It is also only those three fields which get this escaping/mangling, too, looks like.
