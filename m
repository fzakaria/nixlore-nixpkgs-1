From: "nickkadutskyi" <nickkadutskyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between dart and composer packages due to LICENSE files
Date: Thu, 11 Jul 2024 23:59:13 +0000
Message-ID: <326405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326405
X-GitHub-Login: nickkadutskyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am getting a collision error due to presence of files with the same name from different packages (dart and composer)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a flake with such output
    ```nix
        packages.default = pkgs.buildEnv {
          paths = [
            pkgs.dart
            pkgs.php83Packages.composer
          ];
        };
    ```
2. Run `nix profile install .`
3. Get the error: 
    ```
         error: collision between `/nix/store/jd8bj8qyb2pyc09qmy6a5hj72hb9b0ki-composer-2.7.7/LICENSE' and `/nix/store/hj7h9ypvg2mfhiyx9dm550b1f7ka9p1s-dart-3.4.4/LICENSE'
    ```

### Expected behavior
Everything should run smoothly without a collision error

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers
@GRBurst (dart)
@drupol (composer)

### Metadata

```console
[user@system:~]$ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326405
