From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Tue, 29 Apr 2025 05:37:40 +0000
Message-ID: <395602.rc2065525854@nixpkgs.nixlore.dev>
In-Reply-To: <395602.patch.1d2fe24fa4b3@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev> <395602.patch.1d2fe24fa4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#discussion_r2065525854
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -72,11 +72,15 @@ buildPythonPackage rec {
> [...]
>      ]
> -    ++ lib.optionals (stdenv.hostPlatform.system != "x86_64-linux") [
> -      # torch.distributed is disabled by default in darwin
> -      # aarch64-linux also failed these tests
> -      "skorch/tests/test_history.py"
> -    ];
> +    ++ lib.optionals
> +      (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-darwin")

A bit hacky but I can't think of any improvements right now other than disabling the test completely or making changes upstream.
