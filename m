From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.46 -> 1.2.48
Date: Sat, 30 Nov 2024 02:07:47 +0000
Message-ID: <359440.rc1864044316@nixpkgs.nixlore.dev>
In-Reply-To: <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
References: <359440@nixpkgs.nixlore.dev> <359440.patch.db6cb512e542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359440#discussion_r1864044316
X-GitHub-Login: getchoo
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

```suggestion
  checkFlags =
    let
      skippedTests = [
        "TestRhRegionCommand"
        "TestCluster"
      ];
    in
    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
```

The test previously patched out [still fails](https://logs.ofborg.org/?key=nixos/nixpkgs.359440&attempt_id=1ba2ef0e-dae8-496d-966e-d28e394ab8b9) here. Adding this fixed building on x86_64-linux
