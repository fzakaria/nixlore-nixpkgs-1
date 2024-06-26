From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 26 Jun 2024 04:08:02 +0000
Message-ID: <322512.c2190519880@nixpkgs.nixlore.dev>
In-Reply-To: <322512@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#issuecomment-2190519880
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear It's very standard to commit the `.envrc` file, I don't think it's worth everybody having to add it manually for such edge cases. Here are some workarounds you can use:
- Unset `GITHUB_TOKEN` and install the GitHub CLI (`pkgs.github-cli`) instead, which [nixpkgs-review can use](https://github.com/Mic92/nixpkgs-review/blob/b85f5b097bf23480c0d532269aaa50154ed88b06/nixpkgs_review/cli/__init__.py#L147-L150) to get the token
- Set the token in `~/.config/direnv/direnvrc` instead, which gets loaded before `.envrc`
- Use `git update-index --assume-unchanged .envrc` for Git to never try adding it
