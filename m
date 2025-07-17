From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 17:24:58 +0000
Message-ID: <425516.rc2213903580@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2213773561@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2213773561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213903580
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -18,19 +19,31 @@ For new packages please briefly describe the package or provide a link to its ho
>  - For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>    - [ ] `sandbox = relaxed`
>    - [ ] `sandbox = true`
> +- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)

I do like that `nixpkgs-review` is “comprehensive” but I also think that people overuse `nixpkgs-review` when it’s for leaf packages (or especially when it means using up shared resources like the community builders on PRs en masse, at which point we might as well just be doing it in CI). Nixpkgs already uses a lot of GitHub Actions resources and I suspect that GitHub would not be super amused if we started leading people into throwing hundreds or thousands of package rebuilds at their own very generous free GitHub Actions allowance.

@llakala’s point about RAM usage is solved by the reuse of CI evaluation results, but it’s unintuitive that you want to submit the PR, wait for eval, and *then* run `nixpkgs-review`. I don’t know what a good solution is to that, though. But I’d be wary about immediately foregrounding `nixpkgs-review` as The One Way to test builds; I currently feel that I would sooner drop the `nixpkgs-review` checkbox than I would the existing build ones.
