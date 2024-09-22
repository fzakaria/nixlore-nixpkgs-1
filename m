From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add upgrade guide for bumping nix versions
Date: Sun, 22 Sep 2024 16:24:10 +0000
Message-ID: <343731.c2366860604@nixpkgs.nixlore.dev>
In-Reply-To: <343731@nixpkgs.nixlore.dev>
References: <343731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343731#issuecomment-2366860604
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it makes sense to do stable Nix bumps on `staging`. It’s less than 100 rebuilds and it slows down the feedback cycle on any issues dramatically. It also makes it harder to disentangle what failures are caused by the new Nix version as opposed to something else in the cycle; triaging `staging` is already painful enough. We only have a couple `staging` cycles left before the freeze and they’re going to be hectic. I think we should stick to the plan of merging the bump to `master` again on Monday so we can get quick feedback on if it fixes the Hydra issues and have more time for user testing of the new version to flag up any additional problems before the freeze.

cc @K900 who proposed Monday initially
