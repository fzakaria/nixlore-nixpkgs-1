From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Fri, 29 Nov 2024 03:40:02 +0000
Message-ID: <359440.rc1862896123@nixpkgs.nixlore.dev>
In-Reply-To: <359440.rc1862547106@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.rc1862547106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1862896123
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -22,10 +22,9 @@ buildGoModule rec {
> [...]
>    preCheck = ''
> -    # Workaround for cmd/list/rhRegion/cmd_test.go:39
> -    #   Failed to get OCM regions: Can't retrieve shards: Get "https://api.stage.openshift.com/static/ocm-shards.json": dial tcp: lookup api.stage.openshift.com on [::1]:53: read udp [::1]:55793->[::1]:53: read: connection refused
> -    substituteInPlace "cmd/list/rhRegion/cmd_test.go" \
> -      --replace-fail "TestRhRegionCommand" "SkipRhRegionCommand"
> +    # remove tests that require network access
> +    rm cmd/list/rhRegion/cmd_test.go
> +    rm cmd/describe/cluster/cmd_test.go

Thank you for taking the time to point this out. I've reviewed the docs you linked as well as the [buildGoModule source](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix) and I think the refactored commit is better, including the change to use `excludedPackages` to exclude the `tests/e2e` test suite
