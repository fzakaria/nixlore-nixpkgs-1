From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 08 Jul 2024 08:22:45 +0000
Message-ID: <322573.c2213344533@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2213344533
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @seanrmurphy it still builds when i removed autopatch altogether and that seems to have worked.. but should i have just removed the preBuild step? what do you think? guessing one of those subcommands might fail if we don't have the autopatch

The autopatch is necessary to run `workerd` - without the autopatch, it will not be able to find the libraries necessary to run `workerd` and the error I highlighted above should manifest when `wrangler dev` is run.

It can be built without the autopatch, because the 'build' is mostly just copying and downloading files afaict. I believe functionalities that involve querying the API should prob be fine without the autopatching but anything which is dependent on the binaries could fail.

I think the `preBuild` step can be removed - it's somehow a directive to tell autopatch where to look for files; by default it looks under `lib` but it was not clear to me if it performs a full search under this directory or simply looks one level deep. For this reason, I explicitly specified a full path. When running it, it was clear that it does a full tree search under `lib` and hence I don't think it's necessary to specify this path.
