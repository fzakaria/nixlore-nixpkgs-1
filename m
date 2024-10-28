From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Mon, 28 Oct 2024 07:20:37 +0000
Message-ID: <351744.rc1818488196@nixpkgs.nixlore.dev>
In-Reply-To: <351744.rc1818200025@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.rc1818200025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1818488196
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,34 @@ to the team without an approval by at least one existing member.
> [...]
> +
> +# Guidelines for Committers
> +
> +When merging changes, care must be taken to reduce impact to the `master`
> +branch. If a commit breaks evaluation in `master` it could make it into new PR
> +branches and cause further breakage.
> +
> +One approach to avoid merging such problematic changes is to wait for successful Borg evaluation.

So my main reason to wait for Borg was to avoid commits like https://github.com/NixOS/nixpkgs/commit/60900303b5ebdbf43ede288b704b655b33d5e4a5 breaking Darwin eval on master. Though interestingly, the eval failure wasn't even caught by Ofborg before I merged that PR.
