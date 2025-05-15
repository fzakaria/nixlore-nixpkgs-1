From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oncall: Add patch for Falcon 4 support
Date: Thu, 15 May 2025 07:17:08 +0000
Message-ID: <407263.rc2090458926@nixpkgs.nixlore.dev>
In-Reply-To: <407263.patch.a740f49531ab@nixpkgs.nixlore.dev>
References: <407263@nixpkgs.nixlore.dev> <407263.patch.a740f49531ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407263#discussion_r2090458926
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oncall/package.nix b/pkgs/by-name/on/oncall/package.nix
> @@ -55,9 +28,17 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +
> +    # Add support for Falcon 4
> +    # https://github.com/linkedin/oncall/pull/433
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/linkedin/oncall/pull/433.patch";
> +      hash = "sha256-JiDzN3cb8LHZun95mL8HUj6xMrGPish2xhG+zE/1xVA=";
> +      name = "falcon_4_support.patch";
> +    })

Please don't use fetchpatch for resources that might change (yours will change the moment you add commits to the pr or rebase)
see [README.md#patches](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches)
