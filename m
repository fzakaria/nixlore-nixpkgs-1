From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: Build using importNpmLock
Date: Thu, 08 Aug 2024 06:20:00 +0000
Message-ID: <333152.c2275038079@nixpkgs.nixlore.dev>
In-Reply-To: <333152@nixpkgs.nixlore.dev>
References: <333152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333152#issuecomment-2275038079
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? Weren't there concerns already raised on https://discourse.nixos.org/t/buildnodemodules-the-dumbest-node-to-nix-packaging-tool-yet/35733 which seem to counter this claim?

I really don't want to reiterate this discussion (I've had it about 1000 times around the Nix community already and it's always falling on deaf ears):

The biggest problem is cache busting. When the single FOD hash changes the entire intermediate `node_modules` directory is busted, causing a full redownload of the entire dependency graph.

Large FODs optimizes for users with unmetered/fast internet, and outprices those with metered/slow internet from contributing.
This has been a major hassle for me in the past when living in countries with  less developed infrastructure.

Additionally don't like how the UX of how update script requires updating both a `package-lock.json` and some magic nix-specific hash in the update script.
