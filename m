From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.linien-common: fix build
Date: Sun, 15 Sep 2024 06:08:30 +0000
Message-ID: <341388.rc1759972615@nixpkgs.nixlore.dev>
In-Reply-To: <341388.rc1758631965@nixpkgs.nixlore.dev>
References: <341388@nixpkgs.nixlore.dev> <341388.rc1758631965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341388#discussion_r1759972615
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/tests.nix b/pkgs/development/python-modules/linien-common/tests.nix
> @@ -1,26 +1,44 @@
> [...]
> +  disabledTestPaths = [
> +    "tests/test_algorithm_selection.py"
> +    "tests/test_approacher.py"
> +    "tests/test_optimizer_engines.py"
> +    "tests/test_optimizer_utils.py"
> +    "tests/test_robust_autolock.py"
> +    "tests/test_simple_autolock_cpu.py"
> +  ];

These tests require `linien-server`, which you have not yet packaged.
