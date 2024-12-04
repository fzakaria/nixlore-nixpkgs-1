From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 20:23:11 +0000
Message-ID: <358025.c2518485908@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518485908
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would only cover updating, rather than attempting to create the _initial_ lockfile having declared `nugetDeps = ./deps.nix` in buildDotnetModule, however the docs recommend that the initial generation be done without `fetch-deps` anyway.
> 
> That is wrong, we've explicitly made changes so that you can bootstrap a package using `fetch-deps` and it is the way I've been doing for my out-of-tree packages since forever.

My mistake, I missed this line when skim-reading:

> When writing a new expression, you can use the generated `fetch-deps` script to initialise the lockfile.

But my main point was that detecting a sibling file would only work if one already exists; i.e. a `deps.nix` was already generated in the past.

Either way, I don't think it's too important for initialising a new package to also support .nix files. If someone tries to use `deps.nix` with the new json `fetch-deps` in a new package they should notice fairly quickly :crossed_fingers: 

If the `nugetDeps` file doesn't exist, that should produce reasonable error messages already, right?
