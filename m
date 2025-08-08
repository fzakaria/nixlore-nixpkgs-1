From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Fri, 08 Aug 2025 15:35:46 +0000
Message-ID: <425216.c3168330698@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3168330698
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we're not streaming the read of the json anyway, the format might not matter (?).

True.

> Would hydra be OK with these added `recurseForDerivations` booleans?

Unfortunately, this is a longstanding oddity that `nix-env` needs booleans and Hydra needs empty sets. The former will make the latter fail and the latter won't do anything with the former.

I've just now experimented with writing a tree walking Nix expression which collects the maintainers, but I haven't been able to figure out a way to prevent the final data structure construction hitting `earlyoom` on my machine.
