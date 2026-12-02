From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Wed, 02 Dec 2026 00:00:08 +0000
Message-ID: <373042.c7330021548@nixpkgs.nixlore.dev>
In-Reply-To: <373042@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#issuecomment-7330021548
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ @philipmw, I'd like to pick up where this PR left off.

I have a `services.rustic.backups.<name>` module that follows the shape of `services.restic.backups`, with a NixOS VM test: https://github.com/NixOS/nixpkgs/compare/master...jtrv:nixpkgs:rustic-module

- no `sudo` or `systemctl` inside units; prepare/cleanup hooks are plain `preStart`/`postStop`
- `Exec*` arguments go through `utils.escapeSystemdExecArgs`
- configuration is an RFC 42 `settings` option rendered to a TOML profile and passed with `-P <store path>`, so `~/.config/rustic` and `/etc/rustic` can't change the job. A few restic-style options (`repository`, `passwordFile`, `paths`, `exclude`, `initialize`) just fill in `settings`
- an optional separate `rustic-check-<name>` unit with its own timer
- the test runs garage as an S3 server: restic initialises a repo, rustic backs up into it with `opendal:s3`, then restic verifies it after rustic's forget/prune. It also covers excludes, hook failure handling, the check unit and the wrapper command

Left out for now: rclone helpers, `repositoryFile`, `dynamicFilesFrom`, stdin backups (`settings.backup.stdin-command` covers that last one).

My question is about maintenance. I'm happy to open the PR and be listed, but I'd much rather have one of you as a co-maintainer, or hand it to you outright if you'd prefer to own it. You know rustic's config churn (0.9, 0.11) far better than I do, and that's what will break the module over time. Would either of you be up for that?

Disclosure: the module and test were written with Claude Code (Claude Opus 5.5). I've reviewed and tested them, and any PR will carry the `Assisted-by:` trailers.
