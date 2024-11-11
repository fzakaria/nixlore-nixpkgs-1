From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: move to by-name
Date: Mon, 11 Nov 2024 20:20:49 +0000
Message-ID: <355086.c2468959055@nixpkgs.nixlore.dev>
In-Reply-To: <355086@nixpkgs.nixlore.dev>
References: <355086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355086#issuecomment-2468959055
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-prefetch error seems to be unrelated to the by-name move; instead bisection points to https://github.com/NixOS/nixpkgs/pull/354367.

In the meantime, I suggest replacing the `nix-prefetch` call with

```bash
nix-prefetch fetchFromGitHub --owner iv-org --repo invidious --rev "$new_tag"
```

After that invidious updates successfully but the checkPhase fails.
