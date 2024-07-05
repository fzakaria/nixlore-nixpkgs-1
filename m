From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Fri, 05 Jul 2024 21:16:55 +0000
Message-ID: <319836.rc1667164989@nixpkgs.nixlore.dev>
In-Reply-To: <319836.rc1665430150@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev> <319836.rc1665430150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#discussion_r1667164989
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
> @@ -41,9 +41,21 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://github.com/bpftrace/bpftrace/pull/3152 (merged)
> +    ./tcp-bt-no-includes.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3262 (merged)
> +    ./runqlat-bt-no-includes.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3242 (merged)
> +    ./kheaders-not-found-message-fix.patch
> +    # https://github.com/bpftrace/bpftrace/pull/3265
> +    ./kheaders-not-found-message-only-on-error.patch

I consider this PR done -- the way I see it the last bpftrace 0.20.4 had regressions due to no longer extracting ikheaders, so:
- this PR fixes just the regressions (the last upstream PR has been merged since so it's all done)
- once that PR is in we can
  - backport exactly this PR to 24.05 so the regressions get fixed there
  - update nixpkgs-unstable to bpftrace 0.21.1, including using patches as per upstream

If we consider that keeping 24.05 to the older version isn't worth it, then we can just skip this PR and update straight to bpftrace 0.21.1 here then backport that update to 24.05; I don't use 24.05 so I don't have a preference either way (I think the regressions ought to be fixed, I don't care if we fix it by backport to the freezed version or if we just update it)

... Writing this I realized we can also just retarget this PR to 24.05 and open a new one that just updates master, there's no real benefit of 24.05 work being a backport is there.

Anyway, all the dev is done (including the update to bpftrace 0.21.1 in my tree), just tell me what you'd like to merge :)
