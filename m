From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sat, 12 Jul 2025 01:36:07 +0000
Message-ID: <424481.c3064477736@nixpkgs.nixlore.dev>
In-Reply-To: <424481@nixpkgs.nixlore.dev>
References: <424481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481#issuecomment-3064477736
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also set the default for `listenAddress` to `"localhost"`: this matches the upstream default. Previously, we had `127.0.0.1`, which doesn't listen on IPv6.

So, now, the *only* defaults we change from upstream is to make `db_path` wrong, and to disable analytics. Every other default is exactly the same as upstream.

Oh, and yeah, as for `env`,`log_level`,`experimental_dumpless_upgrade`: i verified that the upstream defaults for these are *exactly* identical to what we already had. These options should work *perfectly* if defined using the renamed options.
