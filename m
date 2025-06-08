From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sun, 08 Jun 2025 22:26:08 +0000
Message-ID: <409007.c2954305014@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2954305014
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did run it from the result dir (`./results/harlequin-x86_64-linux/bin/harlequin`). The other harlequin in my path on my machine does not run currently (since it wants tree-sitter).  Running just `harlequin` in the nix-shell of the nixpkgs-review is the same as `./results/harlequin-x86_64-linux/bin/harlequin` btw.  

```
[nix-shell:~/.cache/nixpkgs-review/pr-409007-1]$ readlink ./results/harlequin-x86_64-linux
/nix/store/vzycdk5nwaihch9p7bxfmslv02b9zcw5-harlequin-2.1.2
[nix-shell:~/.cache/nixpkgs-review/pr-409007-1]$ which harlequin
/nix/store/vzycdk5nwaihch9p7bxfmslv02b9zcw5-harlequin-2.1.2/bin/harlequin
[nix-shell:~/.cache/nixpkgs-review/pr-409007-1]$ md5sum /nix/store/vzycdk5nwaihch9p7bxfmslv02b9zcw5-harlequin-2.1.2/bin/harlequin
698dc69da7b66a821aee848041981628  /nix/store/vzycdk5nwaihch9p7bxfmslv02b9zcw5-harlequin-2.1.2/bin/harlequin
[nix-shell:~/.cache/nixpkgs-review/pr-409007-1]$ md5sum ./results/harlequin-x86_64-linux/bin/harlequin
698dc69da7b66a821aee848041981628  ./results/harlequin-x86_64-linux/bin/harlequin
```

And I don't have any PYTHON related env variables in the shell.  

```
[nix-shell:~/.cache/nixpkgs-review/pr-409007-1]$ env|grep PYTHON
_PYTHON_HOST_PLATFORM=linux-x86_64
PYTHONHASHSEED=0
_PYTHON_SYSCONFIGDATA_NAME=_sysconfigdata__linux_x86_64-linux-gnu
```

With that being said, pyarrow is present in the pyproject.toml of the project.  
https://github.com/tconbeer/harlequin/blob/main/pyproject.toml#L54

I have no idea why it isn't an issue on my machine, nor it was previously on 2.0.0 (as it is also on the pyproject of 2.0.0 https://github.com/tconbeer/harlequin/blob/v2.0.0/pyproject.toml#L52).   

I think pyarrow is supposed to be for textual-fastdatatable, and that package already has pyarrow as dependency?

https://github.com/NixOS/nixpkgs/blob/c736ff24eb207acb0d415be67edc7f9656ad2844/pkgs/development/python-modules/textual-fastdatatable/default.nix#L34


EDIT: Since pyarrow is present in the pyproject.toml, I just added it in the deps. And I removed the pythonrelaxdeps for syrupy since it's not a dep anymore. Tell me how it goes.
