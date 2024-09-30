From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 15:44:19 +0000
Message-ID: <344039.c2383562040@nixpkgs.nixlore.dev>
In-Reply-To: <344039@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#issuecomment-2383562040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fine with the current state since it makes the situation easier for extension packages, but I don't really like it.

Exactly how I'm feeling about this, too. It isn't pretty, but it's better than the status quo.

> But I wonder, how much effort would it be to patch PGXS to not assume the output of `pg_config` as base installation directory?

You can't, really. That's what I started with, patching the PGXS Makefiles that PostgreSQL provides. But each extension includes those Makefiles - and then builds on top of that. So we'd have to suddenly patch the extension's Makefiles, too - if we wanted to make that solution generic, i.e. without knowing those Makefiles in advance, then it's... hard.

There is one approach that I didn't try, yet. We could try to wrap the `install` command - and redirect everything that this command tries to install into postgresql's output into one of the extension outputs. Kind of the same approach as in here, but one step earlier.

This would only work, though, if all extensions were really using `install` and not some random `cp` or so, too. I didn't test that, yet.
