From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Thu, 28 Nov 2024 17:47:24 +0000
Message-ID: <359440.rc1862547106@nixpkgs.nixlore.dev>
In-Reply-To: <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1862547106
X-GitHub-Login: getchoo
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

These should be skipped in the way described by the [Go chapter of the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-skip-go-tests)
