From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Mon, 02 Dec 2024 23:49:02 +0000
Message-ID: <359440.rc1866776099@nixpkgs.nixlore.dev>
In-Reply-To: <359440.rc1864044316@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.rc1864044316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1866776099
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -2,31 +2,25 @@
> [...]
> -  preCheck = ''
> -    # Workaround for cmd/list/rhRegion/cmd_test.go:39
> -    #   Failed to get OCM regions: Can't retrieve shards: Get "https://api.stage.openshift.com/static/ocm-shards.json": dial tcp: lookup api.stage.openshift.com on [::1]:53: read udp [::1]:55793->[::1]:53: read: connection refused
> -    substituteInPlace "cmd/list/rhRegion/cmd_test.go" \
> -      --replace-fail "TestRhRegionCommand" "SkipRhRegionCommand"
> -  '';
> +  # skip tests that require network access
> +  checkFlags = [ "-skip=^TestCluster$" ];

I didn't have a proper linux/nixos environment to test in and that test does not fail on darwin (with sandboxing). In any case, I have re-added that test to the list and now I have a linux environment to test builds in. Thank you!
