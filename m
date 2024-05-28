From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-jmx-javaagent: init at 0.20.0
Date: Tue, 28 May 2024 13:04:01 +0000
Message-ID: <311908.rc1617210954@nixpkgs.nixlore.dev>
In-Reply-To: <311908.rc1616955859@nixpkgs.nixlore.dev>
References: <311908@nixpkgs.nixlore.dev> <311908.rc1616955859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311908#discussion_r1617210954
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix b/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +      sha256 = "sha256-i2ftQEhdR1ZIw20R0hRktIRAb4X6+RKzNj9xpqeGEyA=";
> +    };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp $src $out/lib/$jarName

It had a funny name (because the src was copied to `$out/lib/` directly and that's very surprising. Good catch, sorry. Fixed. :)
