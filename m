From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KRunner fails to find installed dictionaries
Date: Fri, 15 Nov 2024 09:20:04 +0000
Message-ID: <356113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356113
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Since upgrading to Plasma 6.2, KRunner fails to find installed dictionaries in NixOS.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install KRunner and some dictionaries. In my case, I have `pkgs.kdePackages.krunner` in `environment.systemPackages` and the following dictionaries in my user's packages:
    ```nix
    users.users.naxdy.packages = builtins.attrValues {
      inherit (pkgs)
        aspell
        hunspell;

      inherit (pkgs.aspellDicts)
        de
        en
        en-computers
        en-science;

      inherit (pkgs.hunspellDicts)
        en_US
        en_US-large
        de_DE;
    };
    ```
2. Enable "Spell Checker" in KRunner's plugins
3. Open KRunner and type in "spell help"

## Expected behavior

KRunner confirms that the word "help" is spelled correctly.

## Screenshots

![image](https://github.com/user-attachments/assets/f0d33fd3-7034-4fa0-8def-dcd52a6322a6)

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Uakari) 24.42.20241107.3aea494`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/i7h0a3zw3nhv0fzyslfs2s4c476a4y9v-source`

## Notify maintainers

@ilya-fedin
@K900
@LunNova
@mjm
@NickCao
@SuperSandro2000
@ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356113
