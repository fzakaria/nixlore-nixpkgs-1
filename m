From: "gernotfeichter" <gernotfeichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Thu, 23 Nov 2023 19:56:45 +0000
Message-ID: <268588.rc1403695598@nixpkgs.nixlore.dev>
In-Reply-To: <268588.rc1403422318@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.rc1403422318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1403695598
X-GitHub-Login: gernotfeichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  vendorHash = "sha256-a2CQZKN/rPWh/Pn9gXfSArTCcGST472tsz1Kqm7M4vM=";
> +  sourceRoot = "${src.name}/linux";
> +  checkPhase = ''
> +    go test -run Test_main_init
> +  '';
> +  buildPhase = ''
> +    go build -o $GOPATH/bin/${pname} main.go

The default buildPhase executes all go tests. The thing is that my go tests are integrative and require a docker daemon (test containers) currently, so I exempted the test execution in the buildPhase and instead I am running the remaining tests (non-docker-tests) in the checkPhase. This was the easiest solution to the problem I could find.

Notice that fetchFromGitHub uses only a tagged version. And since the tagging only happens after having successfully run goreleaser(required for distribution of my releases on non-nixos-systems; which I run currently on my machine with the docker tests enabled), it will not come to the situation where the (full) tests were not positive before running a release on nixpkgs.

Nevertheless I could implement improvements, e.g.:
- Maybe it is doable to run a docker daemon, just for the sake of the integration tests? So far I did not investigate the limits of those package tests.
- Maybe I could move those integration tests from being "tests" to being regular go code (binary).
- Or activate them only based on let's say some environment variable.
Do you have any preference/experience regarding that?

Btw. I just read: https://github.com/NixOS/ofborg and found
> Be gentle; try not to run mass rebuilds or massive builds (like Chromium) on it.

So I guess running a docker daemon would be counted as massive as well, maybe the current solution can be accepted?
