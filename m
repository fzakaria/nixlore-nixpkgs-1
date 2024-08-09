From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: wrap mailman cli to start as mailman user
Date: Fri, 09 Aug 2024 11:54:02 +0000
Message-ID: <332847.c2277777188@nixpkgs.nixlore.dev>
In-Reply-To: <332847@nixpkgs.nixlore.dev>
References: <332847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332847#issuecomment-2277777188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do the same already in some other modules like mastodon, nextcloud, bookstack, healthchecks, pretalx, etc. because those cli also need to run under the user of the application or things don't work as expected. https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2Frun%2Fwrappers%2Fbin%2Fsudo++path%3A%2F%5Enixos%5C%2Fmodules%5C%2F%2F&type=code

> it's different to upstream works

Not really, we make things work with the module, so that people can just use it and don't get terminal pages full of trace just because mailman can't connect to the postgres.

> Also, sudo is not necessarily available.

If you are using anything else, just call mailman already as the mailman user and nothing happens.
