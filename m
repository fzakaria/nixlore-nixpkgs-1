From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Sat, 26 Apr 2025 10:00:25 +0000
Message-ID: <399404.c2832006208@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2832006208
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least you could have waited for @Ma27 to finish the review.

Sorry, I guess I should've been more explicit here: I don't know much about the current state & internals of JS packaging. I looked at this from the perspective of a package maintainer who takes care of a package (grafana) that's affected by this change.

> node-gyp still needs to run, but this is done in yarnBerryConfigHook automatically by setting npm_config_nodedir and npm_config_node_gyp, (inspired by how npmConfigHook does it)

@yuyuyureka if you don't mind, just a question because I'm not sure I fully understand this: the node-gyp is needed for some dependencies, but not for the things in grafana's missing-hashes file (i.e. @rollup/rollup-..., @parcel/watcher-... etc) since we fetch the native versions here already. And this file is needed because these native things aren't locked because of

> Their reasoning for this is that the local cache files (which are meant to be checked in and distributed over git) for these dependencies are ignored and the platform-specific dependencies are re-fetched on each user's computer

right?
