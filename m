From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji-15.0.0 openmoji-color 1.5hr build time
Date: Thu, 21 Mar 2024 13:42:19 +0000
Message-ID: <297644.c2012341710@nixpkgs.nixlore.dev>
In-Reply-To: <297644@nixpkgs.nixlore.dev>
References: <297644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297644#issuecomment-2012341710
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build was canceled for some reason. x86_64 builds on trunk [are timing out](https://hydra.nixos.org/build/253507167) or [failing without an apparent reason](https://hydra.nixos.org/build/253508634), but aarch64 builds complete in as short of a time as [12 minutes](https://hydra.nixos.org/build/253508105). I'm not sure what's going on. I suspect we need the package to require the `big-parallel` feature since the aarch64 builders are much more parallel than the x86_64 ones.

If you don't mind I'd like to wait for the next build cycle before trying to fix this. Maybe it's just a transient failure
