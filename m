From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-cursor: init at 1.1.0
Date: Sat, 10 Feb 2024 18:40:41 +0000
Message-ID: <287612.rc1485214369@nixpkgs.nixlore.dev>
In-Reply-To: <287612.rc1485213104@nixpkgs.nixlore.dev>
References: <287612@nixpkgs.nixlore.dev> <287612.rc1485213104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287612#discussion_r1485214369
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-cursor/package.nix b/pkgs/by-name/ro/rose-pine-cursor/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      hash = "sha256-hanfwx9ooT1TbmcgCr63KVYwC1OIzTwjmxzi4Zjcrdg=";
> +    })
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  dontConfigure = true;
> +  dontBuild = true;

Yeah please remove it, these "automatic phases" exist so the packages that need to use them don't have to specify those extra phases (and thus decreasing the complexity of the derivation), while the packages that do not need to use them can just leave them alone without trouble. Smaller is better :)
