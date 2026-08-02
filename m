From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sun, 02 Aug 2026 17:45:43 +0000
Message-ID: <339195.c5159581535@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5159581535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every setting that can be changed with ALTER DATABASE does not require changes to the rows or table schema stored in the database (we wouldn't want to allow changing the table name though, because we'd need a stable identifier and any changes could potentially conflict

That's not the case: e.g. a refresh of the collation version will require a REINDEX if the locale had some incompatible changes on the respective glibc upgrade. Doesn't happen often, but a REINDEX is incredibly expensive.

Even your example, LC_COLLATE can't be changed at all. And that's the problem: NixOS has no primitives to deal with cases like this.

On top, postgresql used to have more features, for e.g. permission management and that massively bit us when postgresql 15 came out with __noone__ caring about fixing that two weeks before the release.

> I'm thinking that to distinguish between settings that can only be set on database creation and settings that can be changed using ALTER DATABASE we could have respective initialisationSettings & settings options (it looks like an initialisationSettings option was also recommended here: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r382008772).

I mean, I've discussed this at length back then and the name by itself doesn't fix the underlying issue.
After having fought convergent configuration (and that's literally what you're suggesting) once too often, my experience is that convergent configuration always sounds nice on paper, but once you end up with a half-broken state to clean up, I've regretted it anyways every single time.

> Of course, while these cannot guarantee that "the system state is as expected after a switch", they can guarantee that "the system state is as expected after a reboot", whereas this PR only guarantees that "the system state is as expected after a new installation".

This is a bit of a stretch IMHO: with that expectation you can stop using NixOS and start using Ansible or something similar.
The hard part of convergent configuration is never the switch from a clean state into the expected state, but dealing with weird in-between things.

> This compromise was not introduced by this PR, but has been happening continuously since the inception of the NixOS project, occurring from the moment you install a brand new NixOS system (recall the init password, host key, etc.). We have absolutely no reason to make a decision based on this single reason of "extreme fundamentalism".

What you call "extreme fundamentalism" is actually experience of accepting solutions like that in the past & suffering from the consequences such as fixing a ton of modules on short notice before 23.11.
