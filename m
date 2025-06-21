From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 20:59:40 +0000
Message-ID: <418496.rc2160153529@nixpkgs.nixlore.dev>
In-Reply-To: <418496.rc2160149518@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.rc2160149518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2160153529
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
> @@ -0,0 +1,62 @@
> [...]
> +  testClassify('release-25.05')
> +  testClassify('staging-next')
> +  testClassify('staging-25.05')
> +  testClassify('staging-next-25.05')
> +  testClassify('nixpkgs-25.05-darwin')
> +  testClassify('nixpkgs-unstable')
> +  testClassify('haskell-updates')
> +  testClassify('backport-123-to-release-25.05')

Yeah, I think it's overkill for now to run this as a check. I would like to maybe check the list of branches in `push.yml -> on.push.branches` for consistency, eventually. Once we do that, we could add this one as well.
