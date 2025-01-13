From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.virtual-glob: init at 0.2.0
Date: Mon, 13 Jan 2025 07:11:12 +0000
Message-ID: <367475.rc1912751876@nixpkgs.nixlore.dev>
In-Reply-To: <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
References: <367475@nixpkgs.nixlore.dev> <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367475#discussion_r1912751876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtual-glob/default.nix b/pkgs/development/python-modules/virtual-glob/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "virtual_glob"
> +  ];
> +
> +  disabledTests = lib.optionals (pythonAtLeast "3.13.1") [
> +    "test_baseline_pathlib[a/b/c/d.txt;**]"
> +    "test_baseline_pathlib[a/b/c/d.txt;a/b/**]"

```suggestion
    "test_baseline_pathlib"
```
Think our current disabledTests setup does not like parametrized tests
