From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sun, 07 Apr 2024 10:46:02 +0000
Message-ID: <302300.c2041425478@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2041425478
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First breakage I found is that images from `make-disk-image.nix` are broken, seeing stuff like this in the buildlog:

```
[    0.255498] Invalid ELF header magic: != ELF
[    0.256614] Invalid ELF header magic: != ELF
insmod: can't insert '/nix/store/aq5nbyxd3zsi51z1bahfq2ja07ssivqx-linux-6.1.84-shrunk/lib/module[    0.258685] Invalid ELF header magic: != ELF
s/6.1.84/kernel/[    0.259465] Invalid ELF header magic: != ELF
```

Taking a look.

EDIT: so the problem appears to be busybox not supporting zstd-compressed modules. Gonna check if there are usable patches out there, otherwise I'll see if I can get kmod into the image builder.
