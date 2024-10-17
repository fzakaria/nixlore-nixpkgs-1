From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libguestfs: move to by-name, 1.50.1 -> 1.54.0
Date: Thu, 17 Oct 2024 20:25:14 +0000
Message-ID: <349339.c2420487444@nixpkgs.nixlore.dev>
In-Reply-To: <349339@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339#issuecomment-2420487444
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 349339` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vagrant

  12 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- libguestfs
- libguestfs-appliance
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python312Packages.guestfs
- python312Packages.guestfs.dist

Vagant error is unrelated: https://github.com/NixOS/nixpkgs/issues/348938

But it is a bit odd to use the plain `libguestfs` to get access to `virt-sysprep` since it forces the end user to set a `LIBGUESTFS_PATH`.
It seems that no (nixpkgs) vagrant user actually uses this feature, unlike `guestfs-tools`, there were complaints that led to the switch to `libguestfs-with-appliance`
