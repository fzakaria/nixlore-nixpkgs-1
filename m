From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Fri, 06 Dec 2024 23:54:51 +0000
Message-ID: <320783.rc1874150439@nixpkgs.nixlore.dev>
In-Reply-To: <320783.r2486110028@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.r2486110028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874150439
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -21,6 +22,34 @@ def log(msg: str) -> None:
> [...]
> +                tmpdirname=tmpdirname, tree_sitter_bin=bins["tree-sitter"]
> +            ),
> +            stdout=sub.PIPE,
> +            shell=True,
> +        )
> +
> +        # Return True if the command succeeded, False otherwise
> +        return res.returncode == 0

```suggestion
        test_result = subprocess.run(
            [bins["tree-sitter"], "test"],
            stdout=subprocess.PIPE,
            cwd=tmpdirname
        )

        return test_result.returncode == 0
```
