From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 11:07:02 +0000
Message-ID: <417957.rc2156738639@nixpkgs.nixlore.dev>
In-Reply-To: <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.patch.caf4ced10048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2156738639
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.
> +    name: required to merge

[In my personal config](https://github.com/MattSturgeon/nix-config/blob/4bf1f4e4a13b86a08c6551d8c89529eb48695f5c/.github/workflows/check.yml#L76) I named it "success", to indicate that this would happen at the end of the workflow run.

That'd show up as "1 pending check: PR / success"
Vs the current: "1 pending check: PR / required to merge"

Another option: "1 pending check: PR / ok"
Another option: "1 pending check: PR / passes"
Another option: "1 pending check: PR / no issues"
Another option: "1 pending check: PR / no failures"

Naming this meta job isn't easy; I'm not sure _any_ name really makes sense for a job that is required to be skipped :grin: 

But worth getting more nit-picky over the name now, _before_ we hardcode it into our ruleset!
