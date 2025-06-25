From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Wed, 25 Jun 2025 10:05:22 +0000
Message-ID: <409848.c3004189293@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3004189293
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting...
Could you test whether copying the nix-prefetch-git bash script implementation out into a `a.sh` file and executing it manually works any better?

(run `nix build nixpkgs#nix-prefetch-git` or `nix-build '<nixpkgs>' -A nix-prefetch-git` and then copy the script from `result/bin/.nix-prefetch-git-wrapped`)

If it still fails, try extending the script with some env-var debugging, and seeing at which point does it fail and what might be set differently than just using normal `git`.
