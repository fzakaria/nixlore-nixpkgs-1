From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: fix symlink
Date: Wed, 28 May 2025 14:26:55 +0000
Message-ID: <407382.c2916559238@nixpkgs.nixlore.dev>
In-Reply-To: <407382@nixpkgs.nixlore.dev>
References: <407382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407382#issuecomment-2916559238
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it doesn't recreate the symbolic link because it's already present in memory.
And this therefore implies no configuration changes once it's applied once.

I don't think I understand you correctly. Is there some in-memory filesystem involved?

AFAIK, the symlink should only fail if:

- the symlink target path does not exist (unless `L?`)
- the symlink location is invalid. it should at least attempt to create parent directories, but might get file operations errors on RO-mounted devices or whatnot:

> Note that for all line types that result in creation of any kind of file node (i.e. f, d/D/v/q/Q, p, L, c/b and C) leading directories are implicitly created if needed, owned by root with an access mode of 0755. In order to create them with different modes or ownership make sure to add appropriate d lines.

- the symlink location already exists as a directory (unless `L+`)
- the symlink location already exists as a file, and deletion fails due to file operation error (probably not relevant)
- any file operation errors when creating the symlink

In either case it should be logging what went wrong, and I believe that would be logged under `systemd-tmpfiles-setup.service`. Assuming you're using this software, do you get any relevant output when you run `journalctl -eu systemd-tmpfiles-setup.service`?

I'm open to merging this PR, but as drupol says I think it would be better if we figured out what's up with the current solution.
