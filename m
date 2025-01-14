From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ca-derivations/linux: built kernel not bootable
Date: Tue, 14 Jan 2025 22:54:51 +0000
Message-ID: <373871.c2591272996@nixpkgs.nixlore.dev>
In-Reply-To: <373871@nixpkgs.nixlore.dev>
References: <373871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373871#issuecomment-2591272996
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I dug in a bit more and modified 'extract-vmlinux' like so:
```
try_decompress()
{
	# The obscure use of the "tr" filter is to work around older versions of
	# "grep" that report the byte offset of the line instead of the pattern.

	# Try to find the header ($1) and decompress from here
	for	pos in `tr "$1\n$2" "\n$2=" < "$img" | grep -abo "^$2"`
	do
		pos=${pos%%:*}
	        tail -c+$pos "$img" | $3 > $tmp 2> /dev/null
		>&2 echo $tmp $3
		tail -c+$pos "$img" | $3 -t # this bit is new
		check_vmlinux $tmp
	done
}
```
here '$3' is the decompressor e.g. unzstd, so the -t generally means 'run with integrity checks'. My assumption was that linux might do integrity checks on the kernel decompress because that would be sane.

We would expect a bunch of errors as the way the script works is to try decompressing with each algorithm. When decompressing the 'before' and 'after' kernel files, I see, on one:
```
./extract-vmlinux /boot/EFI/nixos/kernel-6.12.8-qoiuszlcwe2g33vo2yru65obglimoxq44izwm4mi5fufx4mvrwvq.efi > /dev/null
/tmp/vmlinux-8O4 gunzip
gzip: stdin is encrypted -- not supported
/tmp/vmlinux-8O4 gunzip
gzip: stdin: header checksum 0xb2b8 != computed checksum 0x27b0
/tmp/vmlinux-8O4 gunzip
gzip: stdin has flags 0x9b -- not supported
/tmp/vmlinux-8O4 lzop -d
lzop: <stdin>: not a lzop file
/tmp/vmlinux-8O4 unzstd
/*stdin*\            : 0 B...     zstd: /*stdin*\: unsupported format
```
and on the ca-derivations version
```
./extract-vmlinux /boot/EFI/nixos/kernel-6.12.8-hwfhfbh6ff3lo3qzsgw675vaone4ugl5ykuagibjbgoop7zezmea.efi > /dev/null
/tmp/vmlinux-ERB gunzip
gzip: stdin is encrypted -- not supported
/tmp/vmlinux-ERB gunzip
gzip: stdin: header checksum 0xb2b8 != computed checksum 0x27b0
/tmp/vmlinux-ERB gunzip
gzip: stdin has flags 0x9b -- not supported
/tmp/vmlinux-ERB lzop -d
lzop: <stdin>: not a lzop file
/tmp/vmlinux-ERB unzstd
/*stdin*\            : 0 B...     /*stdin*\ : Decoding error (36) : Restored data doesn't match checksum
```
so I can only assume that the fixup work in ca-derivations is causing a zstd checksum to fail, and this is causing linux to barf on startup.

Either way, even though my system actually builds, it doesn't boot :(.
