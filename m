From: "askaramirov" <askaramirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package vscode-fhs - fhs ignores directory `/s` (and possibly other fhs related packages)
Date: Mon, 05 Aug 2024 13:18:19 +0000
Message-ID: <332481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332481
X-GitHub-Login: askaramirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i run VSCode (package `vscode-fhs`) i cant see from the app my directory `/s`

Because im using `/s` directory as a "storage" and as my initial shell directory instead of home dir.

But, in the process of `fhs` mounting (`code` binary source code) there is a comparison of string:

```bash
# ...
# loop through all directories in the root
for dir in /*; do
  # if it is a directory and it is not ignored
  if [[ -d "$dir" ]] && [[ ! "${ignored[@]}" =~ "$dir" ]]; then
    # add it to the mount list
    auto_mounts+=(--bind "$dir" "$dir")
  fi
done
#...
```

`[[ ! "${ignored[@]}" =~ "$dir" ]];` - so, problem is here, when we compare `/sbin` with `/s`, `/s` directory is false positively ignored.


### Steps To Reproduce

- Create `/s` directory
- Run `vscode-fhs` package, take a look at `/` with `ls /` in the terminal

### Expected behavior

- All not ignored directories from source file hierarchy should persist in fhs enviroment

### Screenshots


### Additional context


### Notify maintainers

@Artturin 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240802.d049530`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332481
