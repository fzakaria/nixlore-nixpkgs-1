From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 11:32:50 +0000
Message-ID: <322573.c2211744464@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2211744464
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @seanrmurphy i think we should see what happens with #323493 because it contains the missing functions for pnpm workspaces

Makes sense.

More generally, there is an issue here that `wrangler` is updated pretty much every week - I don't think `nixpkgs` can keep up with this cadence. Could make sense to put, say, a flake on flakehub which could be updated more easily/frequently if necessary.

Would be good to have some idea of how frequently this should be updated - my guess would be that, say, a monthly update would be about the right balance between keeping a modern version of `wrangler` and not loading the nixpkgs system too much.

Another point: not sure how much testing we should do before removing the old one - did you consider, say, keeping the old one (which is more or less trusted but perhaps a bit older and not easy to control individually) and adding, say `wranglerx` which is this new version, keeping it there for a few months and then removing the old one subsequently?
