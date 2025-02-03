From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.imgsize: fix build, misc. cleanup
Date: Mon, 03 Feb 2025 16:15:12 +0000
Message-ID: <378665.rc1939664115@nixpkgs.nixlore.dev>
In-Reply-To: <378665.rc1939600920@nixpkgs.nixlore.dev>
References: <378665@nixpkgs.nixlore.dev> <378665.rc1939600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378665#discussion_r1939664115
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
> @@ -2,24 +2,57 @@
> [...]
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # override useless dev setup in conftest.py

Done. I used a more generic approach since it uses single quotes on the dev branch (no need to have the patch break next update).
