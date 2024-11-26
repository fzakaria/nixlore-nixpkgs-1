From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Tue, 26 Nov 2024 05:05:05 +0000
Message-ID: <353578.rc1857777037@nixpkgs.nixlore.dev>
In-Reply-To: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev> <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#discussion_r1857777037
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -4,7 +4,55 @@
> [...]
> +
> +
> +- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [x] ...
> +
> +<!--
> +Invite other users of the component(s) you changed to review your PR by [@-mentioning](https://github.blog/news-insights/mention-somebody-they-re-notified/) them or requesting a review if they're part of the NixOS Github org.

It might be useful to tell users how to figure out who to ping for changes to existing packages. Hopefully there's a simpler way than `nix eval --expr 'let pkgs = import <nixpkgs> {}; in builtins.toString (builtins.map (maintainer: "@${maintainer.github}") pkgs.PACKAGE.meta.maintainers)' --impure --raw`.
