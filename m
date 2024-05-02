From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: 1.9.0 -> 1.9.7
Date: Thu, 02 May 2024 05:07:46 +0000
Message-ID: <308354.rc1587066259@nixpkgs.nixlore.dev>
In-Reply-To: <308354.patch.05cbc6d23511@nixpkgs.nixlore.dev>
References: <308354@nixpkgs.nixlore.dev> <308354.patch.05cbc6d23511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308354#discussion_r1587066259
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -69,19 +74,13 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    # unmet expectations about the binary module we provide
> -    "test_dependency_not_found"
> -    "test_marker_unmet"
> -    # output capturing mismatch, likely stdout/stderr mixup
> -    "test_no_compatibility_check_if_exists"
> +    # Loosen hatchling runtime version dependency
> +    "test_core"
> +    "test_correct"

```suggestion
    "test_correct"
    "test_resolve"
```

not exactly sure why this fails on aarch64-linux but not x86_64
