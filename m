From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Fri, 11 Jul 2025 15:21:48 +0000
Message-ID: <419255.c3062724485@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3062724485
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this not inevitably happen? I need to parse the lockfile at least for the list of packages. 'depending" on that I construct FODs. Why does it matter wether I use the hashes from the lockfile or not?

Right. That’s not something we can do in Nixpkgs and not something the Rust or NPM fetchers do. They create a single FOD that does all the downloads based on the `Cargo.lock` file – that means that the dependency on the lock file is only at build time, not eval time, which avoids IFD. The hash then covers that single FOD.
