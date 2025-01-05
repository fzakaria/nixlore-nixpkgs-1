From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sun, 05 Jan 2025 05:34:25 +0000
Message-ID: <370895.rc1903200018@nixpkgs.nixlore.dev>
In-Reply-To: <370895.rc1903166036@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev> <370895.rc1903166036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#discussion_r1903200018
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-aggregator/package.nix b/pkgs/by-name/gi/git-aggregator/package.nix
> @@ -21,13 +21,13 @@ python3Packages.buildPythonApplication rec {
>    propagatedBuildInputs = with python3Packages; [
>      argcomplete
>      colorama
> -    git
> +    gitMinimal
>      kaptan
>      requests
>    ];

I did a very trivial test by building the derivation and played a bit with it.

```
❯ ./result/bin/gitaggregate 
usage: gitaggregate [-h] -c [CONFIG] [-p] [-d [DIRMATCH]] [--log-level [LOG_LEVEL]] [-e] [--env-file ENV_FILE] [-f] [-j JOBS] {aggregate,show-all-prs,show-closed-prs} ...
gitaggregate: error: the following arguments are required: -c/--config
❯ ./result/bin/gitaggregate show-all-prs
usage: gitaggregate [-h] -c [CONFIG] [-p] [-d [DIRMATCH]] [--log-level [LOG_LEVEL]] [-e] [--env-file ENV_FILE] [-f] [-j JOBS] {aggregate,show-all-prs,show-closed-prs} ...
gitaggregate: error: the following arguments are required: -c/--config
❯ micro repos.yml
~/C/N/nixpkgs > (~push-zqmppkmlywzl (no description set) kmqln aafa541 (empty)) ❯ gitagg^C                                                                                                                      100.90.251.20 | 3s533ms | ❄
❯ ./result/bin/gitaggregate show-all-prs
usage: gitaggregate [-h] -c [CONFIG] [-p] [-d [DIRMATCH]] [--log-level [LOG_LEVEL]] [-e] [--env-file ENV_FILE] [-f] [-j JOBS] {aggregate,show-all-prs,show-closed-prs} ...
gitaggregate: error: the following arguments are required: -c/--config
❯ ./result/bin/gitaggregate -c repos.yml show-all-prs
(INFO) [06:33:42] git_aggregator.repo  product_attribute   https://github.com/OCA/product-attribute/pull/105 in state closed (not merged)
(INFO) [06:33:42] git_aggregator.repo  product_attribute   https://github.com/OCA/product-attribute/pull/106 in state closed (not merged)
```

seems to work :-)
