From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Mon, 21 Oct 2024 04:24:47 +0000
Message-ID: <342933.rc1808086074@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1808072184@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1808072184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1808086074
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    rm -rf ./others
> +    cp -r ./* $out/share/rime-data

IMO overwriting `default.yaml` is bad, if users want to use multiple input schemas simultaneously, or switch between them. Users will effectively have to choose between `default.yaml` from one of the schemas. It should be renamed to a unique name to not conflict.

I'm OK with co-maintaining this package.
