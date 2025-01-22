From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM/virtiofsd: disable seccomp
Date: Wed, 22 Jan 2025 13:19:05 +0000
Message-ID: <375792.c2607231433@nixpkgs.nixlore.dev>
In-Reply-To: <375792@nixpkgs.nixlore.dev>
References: <375792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375792#issuecomment-2607231433
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick fix!

I was trying to reproduce this problem, as you recommended, interactively in the github runner. But I would always get `Waiting for vhost-user socket connection...`. I'm not sure how to reproduce this problem outside of using `make-disk-image.nix`, but I don't think that this is important.

I wanted to test this fix, but the latest nixpkgs [fails to build the kernel in my workflow](https://github.com/rcambrj/nix-pi-loader/actions/runs/12907053674/job/35989696248). I can, however, confirm that [this same change](https://github.com/NixOS/nixpkgs/compare/master...rcambrj:nixpkgs:mic92s-fix-on-building-kernel) applied to the merge commit for #362081, [succeeds](https://github.com/rcambrj/nix-pi-loader/actions/runs/12907595135/job/35991356776).
