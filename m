From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Tue, 08 Apr 2025 07:12:06 +0000
Message-ID: <396451.rc2032538047@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2031793058@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2031793058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2032538047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/zizmor.yml b/.github/workflows/zizmor.yml
> @@ -0,0 +1,35 @@
> +name: Check GitHub Actions with zizmor
> +
> +on:
> +  push:
> +    branches: ["master", "release-**", "staging-**"]

Hm, I thought about this again, and what I said doesn't make much sense. But.. I also don't quite understand why we do `push` here in the first place?

The reason why we do it in `eval.yml` is because we need the eval result for the target branch for the comparison.

Which additional benefit do you see to run this check not only on the changes of a PR, but also again after merging it? I don't see any, yet.
