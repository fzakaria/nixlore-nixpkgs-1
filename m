From: "Nambers" <Nambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python withPackages will reset/disable override
Date: Sat, 06 Jul 2024 06:15:58 +0000
Message-ID: <324974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324974
X-GitHub-Login: Nambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Python withPackages will reset/disable `override` of package.

### Steps To Reproduce
Consider following nix scripts:
```nix
let
  pkgs = import <nixpkgs> { };
  myPython = ((pkgs.python311.override (oldAttr: {
        sourceVersion = {
          major = "3";
          minor = "11";
          patch = "1";
          suffix = "";
        };
      })).overrideAttrs(oldAttrs: 
        {
          src = pkgs.fetchFromGitHub {
            owner = "python";
            repo = "cpython";
            rev = "v3.11.8";
          };
        }));
  myPythonWithPackages = myPython.withPackages (pypkgs: with pypkgs; [pip]);
in
pkgs.mkShell {
  packages = [
    myPython
  ];
}
```
```nix
let
  pkgs = import <nixpkgs> { };
  myPython = ((pkgs.python311.override (oldAttr: {
        sourceVersion = {
          major = "3";
          minor = "11";
          patch = "1";
          suffix = "";
        };
      })).overrideAttrs(oldAttrs: 
        {
          src = pkgs.fetchFromGitHub {
            owner = "python";
            repo = "cpython";
            rev = "v3.11.8";
          };
        }));
  myPythonWithPackages = myPython.withPackages (pypkgs: with pypkgs; [pip]);
in
pkgs.mkShell {
  packages = [
    myPythonWithPackages
  ];
}
```
the first one will result in 3.11.8 but the second one is 3.11.9 which is the original one `pkgs.python311` (w/o any override)

### Expected behavior
Both of above scripts should result in a 3.11.8 python.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info
copying path '/nix/store/kjhgwsnn7wkacncxhrcgc4mx0v82kbdf-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324974
