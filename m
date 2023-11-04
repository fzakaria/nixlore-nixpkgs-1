From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sat, 04 Nov 2023 10:44:06 +0000
Message-ID: <261158.rc1382371123@nixpkgs.nixlore.dev>
In-Reply-To: <261158.r1713742751@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev> <261158.r1713742751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1382371123
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ncurses5
> +  ];
> +
> +  unpackPhase = "unzip $src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp PerformanceTest/pt_linux_x64 $out/bin/performancetest

```suggestion
    cp PerformanceTest/pt_linux_* $out/bin/performancetest
```

We could also make an attrset to get the right suffix (`x64` or `arm64`) for the system.
