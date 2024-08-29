From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Re-enable some tests
Date: Thu, 29 Aug 2024 20:42:10 +0000
Message-ID: <338070.c2318944009@nixpkgs.nixlore.dev>
In-Reply-To: <338070@nixpkgs.nixlore.dev>
References: <338070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338070#issuecomment-2318944009
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI ultimately the issue is because 1) zsh is not isolated (is it because macos has sandbox = false by default?) and 2) nix-darwin configures zshenv so that when $HOME is not ~, it will dump to stderr from gpg-connect-agent. So while this fix should unblock the package builds on darwin, the IN_NIX_SHELL part may be unnecessary once https://github.com/LnL7/nix-darwin/pull/1051 is merged. (The patch that removes unnecessary test skips is still useful regardless.)
