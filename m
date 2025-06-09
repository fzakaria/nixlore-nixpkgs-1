From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{pr,push}: init
Date: Mon, 09 Jun 2025 11:40:59 +0000
Message-ID: <415006.rc2135567465@nixpkgs.nixlore.dev>
In-Reply-To: <415006.rc2134678804@nixpkgs.nixlore.dev>
References: <415006@nixpkgs.nixlore.dev> <415006.rc2134678804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415006#discussion_r2135567465
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -9,6 +9,30 @@ on:
>  permissions: {}
>  
>  jobs:
> +  other:

> PR / Eval / Consistency perhaps? Or Coherence, as in how evaluation all holds together? I’m following a C theme with Comparison.

Hm, not **c**onvinced, yet. I fail to see any similarities / pattern in "aliases" and "flake check", so I went with the classic `misc`  for now. This is less "contrasting" compared to `other`, I think.

I briefly thought about adding something like a `pkgs` prefix to the matrix jobs, so instead of `x86_64-linux`, we'd do `pkgs.x86_64-linux` or so. This would make it clear, that those are about evaluating packages, and the misc jobs is about "a collection of different non-packages stuff". But I think this might result in shortened job names in the graphical output for the matrix job, so not worth it (as it wouldn't improve clarity, but the opposite).
