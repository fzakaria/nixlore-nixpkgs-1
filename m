From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 11:28:49 +0000
Message-ID: <279739.c1882899593@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1882899593
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied https://github.com/NixOS/nixpkgs/commit/11e9e9bb70f8d09494ccbfbc7a6192bf733356ec.patch to my nixpkgs. It did not help. Also doing `compressFirmware = false;` together with it also did not help.

The `boot.initrd.systemd.contents` workaround also seems to not work, and does not even generate a new binary (likely because they are equivalent).

Running `binwalk --verbose --term --rm` against the built `-initrd.efi` only shows amdgpu and GenuineIntel being added to the initrd. Amdgpu comes from a `linux-6.6.8-modules-shrunk` which I find curious.
