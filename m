From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Tue, 29 Apr 2025 07:36:00 +0000
Message-ID: <395602.rc2065704103@nixpkgs.nixlore.dev>
In-Reply-To: <395602.patch.1d2fe24fa4b3@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev> <395602.patch.1d2fe24fa4b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#discussion_r2065704103
X-GitHub-Login: prusnak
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

Shouldn't  we skip for platforms which are not "x86_64-linux" or "aarch64-darwin" so we would include the tests exactly for these?

i.e.

```
(stdenv.hostPlatform.system != "x86_64-linux" && stdenv.hostPlatform.system != "aarch64-darwin")
```

Now we are skipping tests for these major platforms and running them on less common.
