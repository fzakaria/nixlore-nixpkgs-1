From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sat, 21 Sep 2024 05:37:02 +0000
Message-ID: <339195.r2319658857@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#pullrequestreview-2319658857
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU the `options` part is a tombstone as soon as the DB is created, correct? I.e. if the DB exists and you change one of the options, nothing happens.

Doesn't seem very intuitive (or declarative!) to me.

I think the entire approach here is inherently flawed. Also, the reminder that the ensure* stuff caused major pain during the last two NixOS releases for the postgresql maintainers: https://github.com/NixOS/nixpkgs/issues/318777, https://github.com/NixOS/nixpkgs/pull/266270.

\I'd rather not merge.
