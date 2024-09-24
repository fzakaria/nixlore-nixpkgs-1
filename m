From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: klipper-firmware
Date: Tue, 24 Sep 2024 05:45:02 +0000
Message-ID: <343512.c2370242786@nixpkgs.nixlore.dev>
In-Reply-To: <343512@nixpkgs.nixlore.dev>
References: <343512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343512#issuecomment-2370242786
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, removing quotes fix the problem, but is this a normal thing in nix ?
> 
> Like why is there a difference between quoted and unquoted paths, and how does it manages paths with spaces ?
> 
> I’m really sorry if this sound dumb, but i don’t understand a thing at this point.

If you give it as a string, you are basically asking to access `"/home/blablabla"` at build time. At build time, your home is not accessible as build happens in a pretty isolated sandbox.

By giving it as path instead `/home/blabla` you are "pretty much" asking nix to copy that particular path into store before starting a build, and replaces the requested path with a store path.
