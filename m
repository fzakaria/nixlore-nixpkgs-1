From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Thu, 07 Mar 2024 22:21:19 +0000
Message-ID: <283290.rc1516913339@nixpkgs.nixlore.dev>
In-Reply-To: <283290.rc1484902263@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev> <283290.rc1484902263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#discussion_r1516913339
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "5656ab25dc6bb43bae32236fab775658a90d7380";
> +    hash = "sha256-7AORrXi443+VK5lbgcjqW4QS7asbXu/dCKj8uCMC0PY=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/wordlists/fuzzdb
> +    cp -a * $out/share/wordlists/fuzzdb

could the project lie in `share/fuzzdb`, and the wordlists be symlinked to `share/wordlists/fuzzdb`?
