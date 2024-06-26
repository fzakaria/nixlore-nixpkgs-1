From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless service fails to connect to Postgresql over IP after 2.10.1 update.
Date: Wed, 26 Jun 2024 16:13:50 +0000
Message-ID: <322596.c2192091585@nixpkgs.nixlore.dev>
In-Reply-To: <322596@nixpkgs.nixlore.dev>
References: <322596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322596#issuecomment-2192091585
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. So you don't run `paperless` on bare-metal, but in a container, right?
Can you set `PAPERLESS_DEBUG` to YES (or true) and see if the logs reveal more information?
Do you see any connection attempt on your postgresql instance? Any logs? Maybe increase log verbosity and see whether postgres recveives a connection attempt.
If you don't see any connection attempt, I'd suspect a network error from psycopg to your postgresql instance (Maybe something to do with the connection string, ssl, other). If you do see a connection attempt, maybe postgresql log's will tell us why it failed.

I took a quick glance at psycopg github issues with your error but didn't find anything related. Neither did I find anything on the paperless-ngx issue tracker. 
I just updated to current master (well master from yesterday) and have no problems connecting to a (socket based) postgresql instance with paperless 2.10.1.
