From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.tests.release: build nix without flaky aws-sdk-cpp
Date: Wed, 15 Nov 2023 05:06:15 +0000
Message-ID: <266443.rc1393644165@nixpkgs.nixlore.dev>
In-Reply-To: <266443@nixpkgs.nixlore.dev>
References: <266443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266443#discussion_r1393644165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40537,6 +40537,19 @@ with pkgs;
> [...]
>    nix = nixVersions.stable;
>  
> +  # The aws-sdk-cpp tests are flaky.  Since pull requests to staging
> +  # cause nix to be rebuilt, this means that staging PRs end up
> +  # getting false CI failures due to whatever is flaky in the AWS
> +  # SDK tests.  Since none of our CI needs to (or should be able to)
> +  # contact AWS S3, let's just omit it all from the Nix that runs
> +  # CI.  Bonus: the tests build way faster.

Please include a link to the upstream issue: https://github.com/NixOS/nix/issues/7582
