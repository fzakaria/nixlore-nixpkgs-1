From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Sat, 21 Jun 2025 20:51:01 +0000
Message-ID: <418496.rc2160149518@nixpkgs.nixlore.dev>
In-Reply-To: <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev> <418496.patch.7763be5a8046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#discussion_r2160149518
X-GitHub-Login: MattSturgeon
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

Love this!

Makes me wonder if we should have a test somewhere that runs this file and asserts a particular expected output? That's probably a bit overkill; running the script after modifying it, then reading the output should be fine for our use case.
