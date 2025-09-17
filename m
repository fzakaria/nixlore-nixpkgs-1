From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Depend on gitMinimal instead of git
Date: Wed, 17 Sep 2025 10:00:24 +0000
Message-ID: <425114.c3302247890@nixpkgs.nixlore.dev>
In-Reply-To: <425114@nixpkgs.nixlore.dev>
References: <425114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425114#issuecomment-3302247890
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need ssh support here?

Good question. We definitely don't for uses within nixpkgs (there's not a single `fetchgit` with an `ssh` URL), but outside it might indeed become a problem.

Do you think it would be acceptable to check if the URL contains `ssh`, and fall back to full-blown `git` then, and keep it at `gitMinimal` otherwise?
