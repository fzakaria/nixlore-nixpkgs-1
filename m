From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 03:32:00 +0000
Message-ID: <406825.rc2090167436@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090167436
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -76,10 +76,14 @@ let
>    getAttrs =
>      dir:
>      let
> -      raw = builtins.readFile "${dir}/outpaths.json";
> +      # Sorry.
> +      raw = runCommand "outpaths.json" { } ''
> +        zcat ${dir}/outpaths.json.gz > $out
> +      '';

I guess I'll comment on this now ~~before I wake up to an angry mob~~: the IFD is required for making the GHA's usage simpler while still keeping good out-of-GHA behavior.

Furthermore, I'd like to eventually migrate Hydra to use the reimplemented release checks (and a soon-to-come reimplemented `tarball` job), but all of those things more or less require the ability for us to pass eval results around without pulling in a comparatively giant closure (or without us losing the benefits of our current setup wrt parallelism between the system evals).

So if we have to make a singular consumer use IFD, I think it's an acceptable tradeoff.
