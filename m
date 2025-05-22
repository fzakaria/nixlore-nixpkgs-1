From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.txtai: 8.2.0 -> 8.5.0
Date: Thu, 22 May 2025 07:49:55 +0000
Message-ID: <409569.rc2101884580@nixpkgs.nixlore.dev>
In-Reply-To: <409569.patch.480cd683636f@nixpkgs.nixlore.dev>
References: <409569@nixpkgs.nixlore.dev> <409569.patch.480cd683636f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409569#discussion_r2101884580
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
> @@ -9,36 +9,26 @@
> [...]
> -    "ollama"
> -    "packaging"
> -    "pillow"
> -    "pydantic"
> -    "textual"
> -    "typer"
> -  ];
> +  pythonRelaxDeps = true;

Thanks for updating this package as well. However I'd prefer to keep explicitly listing the relaxed deps. Thanks to this, my change to `mcp` broke the build of `oterm`, instead of building fine and releasing a broken version in terms of its mcp functionality. So we caught the problem early and I was able to request upstream adaptation of `oterm`.
