From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.tests.release: build nix without flaky aws-sdk-cpp
Date: Tue, 14 Nov 2023 04:14:30 +0000
Message-ID: <266443.rc1391963048@nixpkgs.nixlore.dev>
In-Reply-To: <266443.rc1390559409@nixpkgs.nixlore.dev>
References: <266443@nixpkgs.nixlore.dev> <266443.rc1390559409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266443#discussion_r1391963048
X-GitHub-Login: infinisil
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

As the original author of the file and probably only user of the path library, I think it's totally okay to introduce `nix` as an argument there. It's an internal file without any stability guarantee.
