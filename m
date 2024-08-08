From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: Build using importNpmLock
Date: Thu, 08 Aug 2024 13:54:30 +0000
Message-ID: <333152.c2275895164@nixpkgs.nixlore.dev>
In-Reply-To: <333152@nixpkgs.nixlore.dev>
References: <333152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333152#issuecomment-2275895164
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't want to reiterate this discussion

To be fair, you _didn't_ have that discussion in that thread nor in the PR adding this function, and the PR was a self merge with no approvals at that, so it's reasonable to assume the discussion was not had at all.

> When the single FOD hash changes the entire intermediate `node_modules` directory is busted, causing a full redownload of the entire dependency graph.

Of course.

> Large FODs optimizes for users with unmetered/fast internet, and outprices those with metered/slow internet from contributing.

(staging merges already outprice such users due to nix's design flaws. Some interesting solutions were discussed in https://discourse.nixos.org/t/why-does-the-nixos-infrastructure-have-to-be-hosted-in-a-centralized-way/46789/32)

Anyway for importNpmLock itself, the most one could say is it _might_ reduce duplicate downloading, _iff_ there's overlap in deps across leaf packages. I don't really see how downloading thousands of smaller files works better on worse internet, when downloading every single file will incur additional (network and file system) overhead.

Such users are outpriced period by the fact of having to download gigabytes every two weeks, not to mention massively slower eval if they don't have a well-specced machine, and I don't see this function addressing that. Especially since nixpkgs is about 4 gigs to clone, in massive part due to vendored lockfiles (!)
