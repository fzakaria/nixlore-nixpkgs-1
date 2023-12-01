From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pollymc: init at 8.0
Date: Fri, 01 Dec 2023 17:34:52 +0000
Message-ID: <270815.c1836513808@nixpkgs.nixlore.dev>
In-Reply-To: <270815@nixpkgs.nixlore.dev>
References: <270815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270815#issuecomment-1836513808
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like you copied the PrismLauncher derivation and just made some minor changes to it. Maybe it would be better if there was a base which contains the common code between PrismLauncher and PollyMC to avoid duplication ? This would also allow to easily bring back old PolyMC into nixpkgs.

I think sharing code between the derivations might be more trouble than it's worth. PollyMC is a small project compared to Prism Launcher, so I don't want to make their maintainers maintain a more complex derivation just for us. And while PollyMC is close to upstream, it has its own release cycle. If, for example, Prism Launcher releases 9.0 and rewrites their whole build system and adds some dependencies, PollyMC will still be on 8.0 and will need to use the old build process.
