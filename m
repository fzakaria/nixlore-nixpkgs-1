From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Sun, 14 Jul 2024 21:53:44 +0000
Message-ID: <325793.c2227493819@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2227493819
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential solution would be to provide the relevant shell environment as an export from Nixpkgs and ensure that the `.envrc` does not import any Nix code from inside the tree (i.e., no `shell.nix`). That would require keeping `nixfmt-rfc-style` versions in sync across the release branches, but any attempt to hijack the facility through a PR would trigger another direnv permissions prompt.
