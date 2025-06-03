From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 16:38:24 +0000
Message-ID: <413498.c2936252993@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2936252993
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does any other module do this? I would argue it's bad practice for a module to enable and configure another module silently by default

Yes, many do, not all though. [createLocally](https://search.nixos.org/options?channel=unstable&show=services.mastodon.database.createLocally&from=0&size=50&sort=relevance&type=packages&query=createlocally) and [createDatabaseLocally](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=createdatabaselocally) and there are other option names, but here's a good enough sample set for this discussion.

I also run a patroni cluster, and examine every module I go to enable to understand how it will behave. I think as a user of a more advanced setup, I expect to have to do more effort.

> argue it's bad practice for a module to enable and configure another module silently by default

This is done across the module system for all kinds of reasons. Different authors and maintainers have different goals and expectations. I don't always agree with it, but I do agree that out of box experience is important.
