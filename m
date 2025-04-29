From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-up: unbreak
Date: Tue, 29 Apr 2025 09:47:57 +0000
Message-ID: <402064.rc2065952896@nixpkgs.nixlore.dev>
In-Reply-To: <402064.rc2062864419@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev> <402064.rc2062864419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064#discussion_r2065952896
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-up/package.nix b/pkgs/by-name/gi/git-up/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  build-system = with python3Packages; [
> +    poetry-core
> +  ];
> +
> +  # required in PATH for tool to work
> +  propagatedBuildInputs = [ gitMinimal ];

wrapPythonPrograms in pkgs/development/interpreters/python/wrap.sh wraps the $out/bin entrypoints in `bin` with the propagated build inputs
