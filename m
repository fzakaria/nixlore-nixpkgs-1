From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Sat, 07 Jun 2025 11:22:37 +0000
Message-ID: <412675.c2952372193@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2952372193
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the use-case around this is to make sure that the root user's password is always in sync with what the config says?

> which seems inconvenient, as it's meant to be run by a system administrator as well.

yeah, though I'm not aware of anything else that actually needs environment variables. And this use-case never worked before unless you were running as Nextcloud user. The sudo-invocation already filtered out env vars before.

> It's a standalone script, so it's not really a worry in this case, and it's just one use-case that I have. Others might have better ones.

That's fair. It wasn't clear to me how this was actually used from the first report and it looked a bit like something, that was intended to be used in an interactive shell.

But yeah, I'm not sure right now. We could probably fix it by injecting OC_PASS everywhere, but this is something I'd like to have a regression test for that and I'd like to have ruled out that we'll have to add 23 additional env vars down the road.

Hence, I'd like to wait for more input first.
