From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Sat, 11 Jan 2025 09:16:38 +0000
Message-ID: <372671.rc1911944727@nixpkgs.nixlore.dev>
In-Reply-To: <372671.rc1911943814@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.rc1911943814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911944727
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    mkdir -p $out/bin
> +
> +    export GOCACHE=$TMPDIR/go-cache
> +    export GOPATH="$TMPDIR/go"
> +
> +    runHook postConfigure
> +  '';
> +

I'd advocate against this, as these are specific to the fuzz target's platform. One may also configure this portion of the build specifically to build for another platform. (separately to`pkgsCross` and friends)
