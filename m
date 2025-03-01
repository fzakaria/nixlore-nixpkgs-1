From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 01 Mar 2025 15:21:44 +0000
Message-ID: <385143.c2692280580@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2692280580
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we are basically undermining the basic promise of NixOS: to have a declarative config with one definitive source

I think this is the source of our disagreement: we interpret "one definitive source" differently. To you, this source seems to be nixpkgs. To me, this source is my configuration. I have very often had packages from old nixpkgs releases on my system (IIRC, in 2021 I had a package from nixpkgs release 17.something). And this is part of what I was promised when I started using nix & nixos, and what makes me keep using it.

The potential breakage you're mentioning are indeed possibilities. Things that could happen someday in the future, maybe.

On the other hand, systems that do not receive security updates for public vulnerabilities is a problem that we're seeing today. Vulnerabilities that probably have botnets scanning for them all over the internet.

If we can reduce the exposure time by even a few hours, it's a great win. Hydra already takes a long time to move forward, so if we need to wait for multiple evals just because home-assistant was broken at the wrong commit, it can easily leave systems vulnerable for a week, or even more. Which is enough for the system to be compromised.

This being said people won't configure a desync for every single of their packages. If you try out this PR, you can see it does take a bit of time and work to configure one properly, so you can feel assured that it won't be used except for repeat offenders (in my case, matrix-synapse and home-assistant, though I'm thinking of removing synapse as it seems to have stabilized better recently).

-----

This being said, I also want to point out that people could use desyncs to setup nixos declarative containers, with eg. `containers.<name>.nixpkgs = services.auto-upgrade.desync.matrix-synapse.pkgs` (pseudo-code, I'm on my phone).

It's not literally speaking what I tested on my system so I can't guarantee it'll work fine, but I can see no reason why it shouldn't.

Would updating the examples to suggest this option feel better to you? This way, modules and packages would be from the same checkout, using the made-for-that nixos declarative containers.
