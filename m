From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: consistent phases header
Date: Thu, 16 Nov 2023 12:50:17 +0000
Message-ID: <267647.rc1395646145@nixpkgs.nixlore.dev>
In-Reply-To: <267647.patch.3b4b805561f1@nixpkgs.nixlore.dev>
References: <267647@nixpkgs.nixlore.dev> <267647.patch.3b4b805561f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267647#discussion_r1395646145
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
> +    echo "started phase $phase"

```suggestion
    echo "Starting phase $phase"
```

The header is showed before the phase is started, though that should be invinsible to the user.
