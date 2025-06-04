From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing: 3.1.0 -> 3.5.3
Date: Wed, 04 Jun 2025 06:30:09 +0000
Message-ID: <413782.rc2125755715@nixpkgs.nixlore.dev>
In-Reply-To: <413782.patch.117ea0db04ec@nixpkgs.nixlore.dev>
References: <413782@nixpkgs.nixlore.dev> <413782.patch.117ea0db04ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413782#discussion_r2125755715
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
> @@ -4,30 +4,45 @@
> [...]
> +    mkdir -p $out/lib/java $out/bin
> +    cp ${core_jar} ${javase_jar} $out/lib/java
> +    substituteAll ${./java-zxing.sh} $out/bin/java-zxing
> +    substituteAll ${./zxing-cmdline-runner.sh} $out/bin/zxing-cmdline-runner
> +    substituteAll ${./zxing-cmdline-encoder.sh} $out/bin/zxing-cmdline-encoder
> +    substituteAll ${./zxing.sh} $out/bin/zxing
> +    chmod a+x $out/bin/*
> +    pushd $out/lib/java

If you are changing `cd` to `pushd`, shouldn't `popd` be added before the hook?
