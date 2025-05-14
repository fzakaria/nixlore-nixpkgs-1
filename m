From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 05:37:29 +0000
Message-ID: <406825.rc2088076114@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2088056341@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2088056341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2088076114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,127 @@
> [...]
> +        echo "The offending paths: $conflictingPaths"
> +        exit 1
> +      fi
> +
> +      touch "$out"
> +    '';
> +
> +    attrpathsPurity = runCommand "attrpaths-purity-check" { } ''

I am all for getting closer to hydra in terms of evaluation, but I think that doubling the CI time is worse than having to occasionally fix this issue. I personally have not encountered this in any pull request I reviewed. In both cases were not actually producing any harm as the channel is not advancing. But it feels like waiting longer for github CI to finish waste more human time than fixing a rare issue. Can we maybe move this check somehow to a different place i.e. something that doesn't run on every pull request? I have the feeling it would be enough to run this just once an hour and add an alert to some matrix channel if it fails.
