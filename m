From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: wrap mailman cli to start as mailman user
Date: Fri, 09 Aug 2024 12:14:22 +0000
Message-ID: <332847.c2277811160@nixpkgs.nixlore.dev>
In-Reply-To: <332847@nixpkgs.nixlore.dev>
References: <332847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332847#issuecomment-2277811160
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not really, we make things work with the module, so that people can just use it and don't get terminal pages full of trace just because mailman can't connect to the postgres.

Feels like a more correct fix would be to fix mailman to not do that, and instead explain that it's running as the wrong user…

> If you are using anything else, just call mailman already as the mailman user and nothing happens.

Maybe we could disable the wrapper if sudo is not enabled?  If we do this widely, we should have a more generic mechanism for this that takes into account doas, etc…
