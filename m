From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 17:46:16 +0000
Message-ID: <425516.rc2213940216@nixpkgs.nixlore.dev>
In-Reply-To: <425516.rc2213773561@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev> <425516.rc2213773561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213940216
X-GitHub-Login: pbsds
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

> Part 1 **(in this order)**:
> 
> * Fits contributing
> * Tested basic functionality
> * Run nixpkgs-review / nixpkgs-review-gha
> 
> ...

(emphasis mine)

This is IMO a priority inversion. It should not be "correct formatting" > "it actually works", it should be the other way around. No one authors their PR commit message first! I think the order of "is it a deal-breaker?" matches the order contributors author their PRs: Does it build? Does it work? Does it break anything? Is it formatted correctly?

As such I'm in favor of keeping the "Built on platform(s)" where it is. Swap the order (in https://github.com/NixOS/nixpkgs/pull/425516/commits/476ea979028c0d17aecc62eaff121c21e1c71f60) between "Fits contributing" and "Tested basic functionality", possibly also trade the `---` for a `##` or `###` heading, and it LGTM. :+1: 

Whether the nixpkgs-review/"Does it break anything?" bullet is in the first or second section is not important to me (and we can always change it). The fact that nixpkgs-review RAM-wise is not possible to run for a large chunk of our contributors is a good argument to put it in the second optional section.
