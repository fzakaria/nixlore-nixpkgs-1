From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sat, 01 Aug 2026 14:35:31 +0000
Message-ID: <339195.c5151877763@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5151877763
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, including rollbacks. Every setting that can be changed with `ALTER DATABASE` does not require changes to the rows or table schema stored in the database (we wouldn't want to allow changing the table name though, because we'd need a stable identifier and any changes could potentially conflict).

It might not be a "pure" rollback, because some state may persist between generations if an older state doesn't explicitly set an option defined in a newer generation, but everything that is explicitly requested in the older generation would be restored (if we wanted to avoid this, we could exhaustively define defaults for all settings, but maintaining those defaults would be more work).

<hr>

I'm thinking that to distinguish between settings that can only be set on database creation and settings that can be changed using `ALTER DATABASE` we could have respective `initialisationSettings` & `settings` options (it looks like an `initialisationSettings` option was also recommended here: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r382008772).

This PR could implement `initialisationSettings`, and we could implement `settings` using `ALTER DATABASE` in a follow-up PR (if we decide it's worth the maintenance cost).

I'm personally more interested in this PR which would implement `initialisationSettings`, because it would simplify the initialisation for synapse servers, but I also see how a more intuitive `settings` option would be valuable for any setting that can be changed with `ALTER DATABASE`.
