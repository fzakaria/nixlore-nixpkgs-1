From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linux-builder: set NIX_PATH nixpkgs to pkgs.path
Date: Sun, 19 Nov 2023 19:42:05 +0000
Message-ID: <268523.c1817957719@nixpkgs.nixlore.dev>
In-Reply-To: <268523@nixpkgs.nixlore.dev>
References: <268523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268523#issuecomment-1817957719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not meant to be used interactively - just a remote builder. It does not need to evaluate anything, so it doesn't need any NIX_PATH, registry or whatsoever.

Storage is also scarce, especially because the VM disk has a limit, so I'm not eager to spoil it with files that aren't going to be used most of the time.

Perhaps we should replace the global `nix` installation by a command that only allows store protocol forwarding.

Don't get me wrong, I would quite like to have a VM management module in NixOS and nix-darwin, but this is not that. It could be implemented on top of such a general module, but not the other way around.
VM management would involve support for multiple VMs, a focus on allow arbitrary configurations, defaults that are closer to NixOS defaults, and generally more nice things. It may or may not be built on libvirt.
When approached this way, there will be no conflict between these two use cases, because the remote builder module can use the general module and configure its own optimizations to achieve its goal of being a lightweight, single purpose VM.
