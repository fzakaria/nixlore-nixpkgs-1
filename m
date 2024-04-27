From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sat, 27 Apr 2024 07:08:51 +0000
Message-ID: <290715.c2080395285@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2080395285
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there would be two ways to keep this FOD deterministic:

1. Pin pnpm to some version
2. Write a program to fetch pnpm deps, like `fetchNpmDeps` does

For 1., We should probably version the function, so `fetchPnpmDeps` could become `fetchPnpmDeps9` (assuming we pin it to a version that supports lock file version 9). Consumers only need to "update" to the latest version of this function if they need support for a newer lockfile version. I could see this break down if we need to bump the pinned version because of a security vulnerability or if there are minor lock file version bumps (i.e. 9.0 -> 9.1)
