From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 09 Jan 2024 18:14:13 +0000
Message-ID: <279789.c1883553143@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1883553143
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, why not a NixOS option that does all the right plumbing?

I do have one for my own configs, but they are specifically generated from `Modeline`s:
- https://github.com/nazarewk-iac/nix-configs/blob/b9d935fca851e63a719e9bf6242c91bb10e1fe7d/modules/hardware/edid/default.nix
- https://github.com/nazarewk-iac/nix-configs/blob/b9d935fca851e63a719e9bf6242c91bb10e1fe7d/modules/profile/host/krul/default.nix#L101-L105

While I can think of 3 ways to set this up:
1. `pkgs.edid-generator` (what I'm using)
2. crafting one yourself (see #279739)
3. pulling from https://github.com/linuxhw/EDID , implemented one in #195815

I don't really have time to spare to refine and publish such a module right now.

To be honest main motivations for publishing this change at all were:
1. 3rd party interest at #279739 
2. actually breaking my own configs by refactoring `/lib/firmware` into `/lib` at https://github.com/NixOS/nixpkgs/commit/a514d8c148e78d0d222689bdae55d242e0ff454e
