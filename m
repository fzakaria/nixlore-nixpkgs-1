From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.tests.release: build nix without flaky aws-sdk-cpp
Date: Mon, 13 Nov 2023 03:40:21 +0000
Message-ID: <266443.rc1390596821@nixpkgs.nixlore.dev>
In-Reply-To: <266443.rc1390559409@nixpkgs.nixlore.dev>
References: <266443@nixpkgs.nixlore.dev> <266443.rc1390559409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266443#discussion_r1390596821
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
> @@ -10,9 +10,16 @@
> [...]
> -    nix
> +    # The aws-sdk-cpp tests are flaky.  Since pull requests to
> +    # staging cause nix to be rebuilt, this means that staging PRs
> +    # end up getting false CI failures due to whatever is flaky in
> +    # the AWS SDK tests.  Since none of our CI needs to (or should
> +    # be able to) contact AWS S3, let's just omit it all.  Bonus:
> +    # the tests build way faster.
> +    (nix.override { withAWS = false; })

> We can avoid the duplication

Okay, I refactored to avoid duplication


> not trying to make this file usable on its own, requiring people to go through `release.nix` instead

I don't necessarily object to that, but a policy change like that should not be mixed up with this PR which simply turns off `withAWS` for CI.
