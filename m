From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: consistent phases header
Date: Fri, 17 Nov 2023 01:12:49 +0000
Message-ID: <267647.rc1396558309@nixpkgs.nixlore.dev>
In-Reply-To: <267647.patch.3b4b805561f1@nixpkgs.nixlore.dev>
References: <267647@nixpkgs.nixlore.dev> <267647.patch.3b4b805561f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267647#discussion_r1396558309
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1495,17 +1495,7 @@ distPhase() {
> [...]
> -        buildPhase) echo "building";;
> -        checkPhase) echo "running tests";;
> -        installPhase) echo "installing";;
> -        fixupPhase) echo "post-installation fixup";;
> -        installCheckPhase) echo "running install tests";;
> -        *) echo "$phase";;
> -    esac
> +    echo "Running phase: $phase"

I found an old nix ux doc (which eelco was presumably involved in) in which `Running phase:` was used, so I changed it to that

https://github.com/tweag/nix-ux/blob/master/first_steps_with_nix_v2.md

Found it while browsing
https://github.com/search?q=%2FRunning+phase%3A%2F&type=code
