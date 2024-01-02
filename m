From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: PHP 8.3 with php-acpu
Date: Tue, 02 Jan 2024 10:35:40 +0000
Message-ID: <278243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278243
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I have this in my flake:
```
  environment.systemPackages = [
    pkgs.nodejs
    pkgs.nodePackages.node-pre-gyp
    (pkgs.php83.buildEnv {
      extensions = ({enabled, all}: enabled ++ (with all; [
        apcu
        bcmath
        gmp
        imagick
        opcache
        pdo
        pdo_pgsql
        redis
      ]));
      extraConfig = ''
        apc.enable_cli = 1
      '';
    })
  ];
```
### Build log

https://gist.github.com/voidzero/596e5d1c9ef60aa552a30fbc540ce367#file-php_test_results_20231230_2225-txt-L288

### Additional context

NixOS 23.11.

### Notify maintainers

@aanderse @drupol @etu @Ma27 @talyz

### Metadata

The metadata from nix-info -m is not relevant as I am currently on 23.05 but performing an upgrade to 23.11. The system is x86_64-linux. multi-user and sandbox are yes.

Workaround: This issue does not occur on php82 so I'll be using that for now.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278243
