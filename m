From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Fri, 06 Dec 2024 23:50:09 +0000
Message-ID: <320783.rc1874148756@nixpkgs.nixlore.dev>
In-Reply-To: <320783.r2486110028@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.r2486110028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1874148756
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -21,6 +22,34 @@ def log(msg: str) -> None:
> [...]
> +
> +
> +def check_grammar(data) -> bool:
> +    path = data["path"]
> +
> +    with tempfile.TemporaryDirectory() as tmpdirname:
> +        # Copy grammar to a temporary directory
> +        run_cmd(copy_grammar_to_tmpdir(path, tmpdirname))

This creative abuse of `yield` is a peculiar pattern, is that used a lot around Nixpkgs? I guess it's to save on diff noise when updated, but it cost me quite some time to grasp why we even to do that. In this particular case it's not at all evident why we're removing the implementation details from the call site and don't do the direct thing: 

```suggestion
def check_grammar(data) -> bool:
    path = data["path"]

    with tempfile.TemporaryDirectory() as tmpdirname:
        run_cmd([ "cp", "--no-preserve=mode,ownership", "-r", f"{path}/.", tmdirname])
```
