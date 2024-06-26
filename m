From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Wed, 26 Jun 2024 12:47:39 +0000
Message-ID: <322022.c2191607205@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2191607205
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`resolve` is 501 because it's the number directly after `mkBefore` (500): [see comment](https://github.com/NixOS/nixpkgs/blob/072054ccb5d8c73ee0cc75d37b3e5d16c33d2de4/nixos/modules/system/boot/resolved.nix#L168). So, I _think_ making libvirt NSS modules `mkBefore` is the right way to go. Not sure if it's worth adding a NixOS test for, but it wouldn't be hard.
