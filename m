From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Thu, 24 Oct 2024 14:55:12 +0000
Message-ID: <333837.c2435529602@nixpkgs.nixlore.dev>
In-Reply-To: <333837@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#issuecomment-2435529602
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we not add a boolean input to the dmenu-rs expression to indicate whether we want plugins or not, have it default to false, and then add a line to all-packages.nix to define the version with plugins enabled?
> 
> It seems a bit excessive to have the cargo lock file in the repo twice. And we probably want to update them together anyway.

Yeah, I think refactoring the packages so that they rely on the same underlying, parameterized nix build is a great idea! Let me do that -- and thank you for chiming in. I kind of just didn't know what the conventions were around that, so kept things simple and "copy-paste" until someone suggested a better way.

However, I think we'll need two `Cargo.lock` files regardless. The plugins are defined at build-time and the selection of plugins are used in the upstream `make` build to dynamically generate the proper `Cargo.lock` file (hence why I opted to check it in at all originally). There's probably a better, clever way to work with dynamic `Cargo.lock` files with nixpkgs' rust tooling, but I haven't been able to figure it out.
