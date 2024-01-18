From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: add lib to repl to make debugging even easier
Date: Thu, 18 Jan 2024 14:59:05 +0000
Message-ID: <279170.c1898642352@nixpkgs.nixlore.dev>
In-Reply-To: <279170@nixpkgs.nixlore.dev>
References: <279170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279170#issuecomment-1898642352
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's on the edge of fitting within the allocated size. It passed on arm.

The build does pull in all of its dependencies, to make sure it can build a fresh configuration in Nix in the VM, so that might explain a large need.
Might be worth checking that the NixOS runtime closure is kinda ok, but other than that we should just increase the disk allocation.
