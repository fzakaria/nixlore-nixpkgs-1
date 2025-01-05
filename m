From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.9.1 -> 0.10.3
Date: Sun, 05 Jan 2025 09:35:45 +0000
Message-ID: <370650.rc1903232663@nixpkgs.nixlore.dev>
In-Reply-To: <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
References: <370650@nixpkgs.nixlore.dev> <370650.patch.479fe8d5806f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370650#discussion_r1903232663
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -78,15 +78,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [
> +      "tests/network_manager/test_darwin.py"
> +    ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/borgbase/vorta/releases/tag/${src.rev}";
> +    changelog = "https://github.com/borgbase/vorta/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/borgbase/vorta/releases/tag/${src.tag}";
```
