From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 17:59:20 +0000
Message-ID: <414083.c2945510801@nixpkgs.nixlore.dev>
In-Reply-To: <414083@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#issuecomment-2945510801
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure where the rebuilds come from however...

It's all `.desktop` entries.

1. I downloaded the [comparison results](https://github.com/NixOS/nixpkgs/actions/runs/15472034456/artifacts/3269422975)
2. On master, I generated all the relevant drvs for those paths: `NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix-instantiate --strict --json $(jq -r '.attrdiff.changed[]' ~/Downloads/comparison/changed-paths.json | sed 's,^,-A ,')`
3. Did the same on the branch
4. Ran `nix-diff` on the results: `python -c 'b = [s.rstrip() for s in open("/tmp/before.drvs").readlines()]; a = [s.rstrip() for s in open("/tmp/after.drvs").readlines()]; print("\n".join(f"nix-diff {before} {after}" for before, after in zip(b, a)))' | bash`
5. Read through them.

Every single one was a `.desktop` entry. Common, evidently.
