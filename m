From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 22:50:59 +0000
Message-ID: <326020.c2221656823@nixpkgs.nixlore.dev>
In-Reply-To: <326020@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#issuecomment-2221656823
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this PR may be trying to do too much at once. The original idea of git enabled if flakes enabled was fine, but now messing with git.package (although with good intent), is subject to a lot of potential problems down the line. In my opinion, these two could be two separate PRs.

The change from git -> gitMinimal has to be done carefully because it would be ideal to not introduce any regressions, hence why I feel a separate PR might be a better approach.

Overall I like the PR, I can bet that the majority of flake users also probably have git enabled along their system, so this is a relatively sane default to take.
