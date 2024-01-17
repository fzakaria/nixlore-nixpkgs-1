From: "serpent213" <serpent213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Wed, 17 Jan 2024 14:46:54 +0000
Message-ID: <280767.c1895962393@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1895962393
X-GitHub-Login: serpent213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah, I played with that a bit hoping it would be good, but I found that it was poorly implemented and you're better off making a systemd service that does a git commit and push on the service outside of node-red. I find that node-red is really good on its own, with the core nodes, and a few manually packaged nodes.
> 
> Giving node-red access to NPM means you can try to install any unreproducible node, and potentially break your installation. Giving node-red access to git and ssh-keygen results in key management issues that are complex to solve with nix/jq/systemd since it doesn't give you methods of providing the keys and tries to do everything itself. The git interface is not complete or worth using IMO.

I agree, “projects” is basically still beta. I'm pretty new to Nix (and NodeRED) and I like to keep my little unreproducible, mutable corners – especially for exploring a technology and various modules in this case. It's just not much fun to poke around declarations for half an hour for a quick test. On a production system it's different, of course, but I feel it's nice to keep both ways open (for Nix in general).

Closing this issue now, thank you for your helpful input!

P.S.: Still I think

> I would rename withNpmAndGcc to withBuildEnv (and have it include nodejs and bash)

would be a good idea.  😌
