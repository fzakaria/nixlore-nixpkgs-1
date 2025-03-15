From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Sat, 15 Mar 2025 13:33:50 +0000
Message-ID: <379049.c2726558721@nixpkgs.nixlore.dev>
In-Reply-To: <379049@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#issuecomment-2726558721
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a much longer, but more robust method:

```python
import shutil
from pathlib import Path
from os.path import realpath

git_tree = Path("example").resolve()
crate_tree = git_tree / "my_crate"

def ignore_func(dir_str: str, path_strs: list[str]) -> list[str]:
    ignorelist: list[str] = []

    dir = Path(realpath(dir_str, strict=True))

    for path_str in path_strs:
        path = dir / path_str
        
        # Filter out cyclic symlinks and symlinks pointing at nonexistant files
        try:
            target_path = Path(realpath(path, strict=True))
        except OSError:
            ignorelist.append(path_str)
            print(f"Failed to resolve symlink, ignoring: {path}")
            continue

        # Filter out symlinks that point outside of the current crate's base git tree
        if not target_path.is_relative_to(git_tree):
            ignorelist.append(path_str)
            print(f"Symlink points outside of the crate's base git tree, ignoring: {path} -> {target_path}")
            continue
        
    return ignorelist

if Path("crate_out_dir").exists():
    shutil.rmtree("crate_out_dir")

shutil.copytree(crate_tree, "crate_out_dir", ignore=ignore_func)
```

This still can't deal with recursive directories, eg. `foo/self/ -> foo/`, obviously.
But those, I must assume are very rare.
