From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing: 3.1.0 -> 3.5.3
Date: Wed, 04 Jun 2025 06:29:29 +0000
Message-ID: <413782.rc2125754773@nixpkgs.nixlore.dev>
In-Reply-To: <413782.patch.117ea0db04ec@nixpkgs.nixlore.dev>
References: <413782@nixpkgs.nixlore.dev> <413782.patch.117ea0db04ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413782#discussion_r2125754773
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
> @@ -4,30 +4,45 @@
> [...]
> -    substituteAll "${./zxing-cmdline-runner.sh}" "$out/bin/zxing-cmdline-runner"
> -    substituteAll "${./zxing-cmdline-encoder.sh}" "$out/bin/zxing-cmdline-encoder"
> -    substituteAll "${./zxing.sh}" "$out/bin/zxing"
> -    chmod a+x "$out/bin"/*
> -    cd "$out/lib/java"; for i in *.jar; do mv "$i" "''${i#*-}"; done
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/java $out/bin

I honestly find fully quoted variable expansions more readable in general (yes, our stdenv is messed up and we cannot yet afford spaces in the store path, but unquoted expansions should always cause stopping and thinking about the context)
