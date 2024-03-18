From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setup.sh is not compatible with bash 3.x anymore
Date: Mon, 18 Mar 2024 15:40:41 +0000
Message-ID: <296936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296936
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`setup.sh` received a bit of syntax (`;&`) in e07a2fab7f065c3fa084027f07dcf8cafbd19394 that is not compatible with bash versions before 4.0 (see [bash's CHANGES file](https://tiswww.case.edu/php/chet/bash/CHANGES)). This breaks direnv for darwin users with a confusing error message.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new flake with `nix flake new asdf`
2. `cd asdf`
3. Replace the content of `flake.nix` with:
    ```nix
    {
      inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

      outputs = { self, nixpkgs }:
        let
          pkgs = nixpkgs.legacyPackages.aarch64-darwin;
        in
        {
          devShell.aarch64-darwin = pkgs.mkShellNoCC { };
        };
    }
    ```
4. Run `git add .`
2. Run `nix run github:NixOS/nix#nix print-dev-env | bash` to see the error:
    ```
    warning: Git tree '/Users/feuh/repos/advent_of_code' is dirty
    warning: creating lock file '/Users/feuh/repos/advent_of_code/gleam/asdf/flake.lock': 
    • Added input 'nixpkgs':
        'github:NixOS/nixpkgs/c75037bbf9093a2acb617804ee46320d6d1fea5a?narHash=sha256-rL5LSYd85kplL5othxK5lmAtjyMOBg390sGBTb3LRMM%3D' (2024-03-16)
    warning: Git tree '/Users/feuh/repos/advent_of_code' is dirty
    bash: line 1604: syntax error near unexpected token `;'
    bash: line 1604: `            ;&'
    ```
### Expected behavior

I would expect this to work. However, I understand that it is potentially not within the scope of nixpkgs to support 17-year old versions of bash.

So the only thing I can expect from nixpkgs here is to add some check to the top of `setup.sh` like so:
```
if [[ ${BASH_VERSINFO[0]} -lt 4 ]]; then
    echo "nixpkgs requires Bash version 4.0 or later."
    exit 1
fi
```
Users can then solve the problem by installing a newer version of bash from nixpkgs.

### Additional context

direnv should solve this problem by using a version of bash from nixpkgs when evaluating a `flake.nix` or `shell.nix` file. I'll open a ticket regarding that in their repo and link it here.

I originally thought this was an issue of nix itself, see https://github.com/NixOS/nix/issues/10263

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - channels(feuh): `"stable-22.11-darwin, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296936
