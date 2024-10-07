From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Mon, 07 Oct 2024 23:43:31 +0000
Message-ID: <336261.rc1791008129@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1790522070@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1790522070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1791008129
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-reviews.sh b/ci/request-reviews/request-reviews.sh
> @@ -0,0 +1,95 @@
> [...]
> +git clone --bare --filter=tree:0 --no-tags --origin upstream "${extraArgs[@]}" https://github.com/"$baseRepo".git "$tmp"/nixpkgs.git
> +
> +log "Fetching the PR commit history"
> +# Fetch the PR
> +git -C "$tmp/nixpkgs.git" remote add fork https://github.com/"$prRepo".git
> +# Make sure we only fetch the commit history, nothing else
> +git -C "$tmp/nixpkgs.git" config remote.fork.promisor true
> +git -C "$tmp/nixpkgs.git" config remote.fork.partialclonefilter tree:0

Yeah that's also where I learned about it, I can add a comment up top :)
