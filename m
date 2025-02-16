From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Sun, 16 Feb 2025 11:43:41 +0000
Message-ID: <317026.rc1957306217@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1957306217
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

At least the root, mount point, and device fields in `/proc/$PID/mountinfo` are POSIX paths, meaning they are strings of bytes that do not contain a null byte. Given that the format of`/proc/$PID/mountinfo` relies on space-separated fields in line-separated records, it escapes several items in path-type fields by replacing them with a `\` followed by three octal digits encoding the byte (e.g. a UTF-8 newline is replaced by `\012`). You'll need to decode these escapes before using the resulting `OsString` to construct a `Path` object, if you want to be robust against weird paths. `install-grub.pl` doesn't do this, but it's buggy overall.

Possibly some of the other fields have this kind of escaping also, not sure.
