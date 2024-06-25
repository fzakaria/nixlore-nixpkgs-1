From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we run `.../node-packages/generate.sh` in batches instead of on every new package?
Date: Tue, 25 Jun 2024 20:45:19 +0000
Message-ID: <322064.c2189937056@nixpkgs.nixlore.dev>
In-Reply-To: <322064@nixpkgs.nixlore.dev>
References: <322064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322064#issuecomment-2189937056
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should be formalized, as we should be working to remove as many packages as possible from `node-packages` into the main set, or drop those that are unused. For instance, why is bower still listed? It's been unmaintained for many years now(last commit was 2 years ago), and thus I feel it should be dropped. Doing any sort of regular maintainence on the set is a hassle, and I think setting up CI for it only encourages the migration to take longer than it has to. Also, you have to run the script to add it to `node-packages.nix` anyways, so it would have to be run whether or not it's autorun in CI.

Edit 1: I honestly think that the node-packages package set should be frozen, and dependencies shouldn't be updated, as it causes a massive amount of churn. Packages should just be migrated out as necessary, but the ones there currently should not be updated, as that also encourages migrating packages away if people want them to be updated.
