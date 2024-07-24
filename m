From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 18:28:57 +0000
Message-ID: <328258.rc1690260219@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1690260219
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -34,65 +44,61 @@
>    rocmSupport ? config.rocmSupport,
>    rocmPackages ? { },
>    gpuTargets ? [ ],
> -}:
> +}@args:

would suggest let-binding `stdenv` appropriately to avoid the shadowing instead of capturing via `@` [then `inherit stdenv;` inside the main attrset]
