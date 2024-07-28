From: "Hannes1909" <Hannes1909@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pwgen-secure - invalid escape sequence
Date: Sun, 28 Jul 2024 13:59:59 +0000
Message-ID: <330656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330656
X-GitHub-Login: Hannes1909
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
spwgen prints 2 lines with invalid syntax, but after that seems to work just fine:
```
[user@system:~]$ spwgen slut 16
/nix/store/99awa706j1q0cg8xv79xc5k1wi95zymx-pwgen-secure-0.9.1/bin/.spwgen-wrapped:2: SyntaxWarning: invalid escape sequence '\ '
  """
$v#%WaRk!cqWl#Tz
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Installed pwgen-secure via home manager:
```
{ 
  home.packages = with pkgs; [
    pwgen-secure
  ];
}
```
2. home-manager switch
3. any spwgen call gives the invalid syntax warning before printing the desired password

### Expected behavior
SyntaxWarning should not be raised

### Screenshots
I can provide screenshots, but no additional information could be gained

### Additional context
My default shell is Fish, but I can also reproduce the warning when calling spwgen from Bash

### Notify maintainers
@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11pre657537.5ad6a14c6bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330656
