From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sun, 02 Jun 2024 21:53:06 +0000
Message-ID: <298527.rc1623658688@nixpkgs.nixlore.dev>
In-Reply-To: <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev> <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#discussion_r1623658688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +    ncurses
> +  ];
> +
> +  checkFlags = lib.optionals (stdenv.targetPlatform.system == "aarch64-darwin") [
> +      # Unexplained fail
> +      # https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2053758845
> +      "--skip=first_run_prompt_accept"
> +    ];

```suggestion
  checkFlags = lib.optionals (stdenv.targetPlatform.system == "aarch64-darwin") [
    # Unexplained fail
    # https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2053758845
    "--skip=first_run_prompt_accept"
  ];
```
