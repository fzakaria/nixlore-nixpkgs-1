From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.20.5 -> 1.21.1
Date: Fri, 24 Nov 2023 01:48:41 +0000
Message-ID: <267531.c1825055342@nixpkgs.nixlore.dev>
In-Reply-To: <267531@nixpkgs.nixlore.dev>
References: <267531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267531#issuecomment-1825055342
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this update is worth mentioning in the 24.05 release notes.

List of breaking changes from the Gitea release notes to hopefully speed this along.

- Custom themes and other assets that were previously stored in `custom/public/*` now belong in `custom/public/assets/*`
- Config option `[server].SSH_AUTHORIZED_KEYS_BACKUP` now defaults to `false`
- New instances of Gitea using MySQL now ignore the `[database].CHARSET` config option and always use the `utf8mb4` charset, existing instances should migrate via the `gitea doctor convert` CLI command
- The CLI was refactored to more strictly enforce parameter ordering, see [here](https://blog.gitea.com/release-of-1.21.0/#%EF%B8%8F-refactor-gitea-cli-25959) for some examples
- The inbuilt SSH server now validates that certificates used in authentication are user certificates and not server certificates, matching the behavior of OpenSSH
- Gitea Actions no longer has a "running" status for commits
