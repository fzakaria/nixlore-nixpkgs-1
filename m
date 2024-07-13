From: "nickkadutskyi" <nickkadutskyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wp-cli and php83 conflict
Date: Sat, 13 Jul 2024 20:32:28 +0000
Message-ID: <326908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326908
X-GitHub-Login: nickkadutskyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Have a flake with such output
    ```nix
        packages.default = pkgs.buildEnv {
          paths = [
            pkgs.wp-cli
            pkgs.php83
          ];
        };
    ```
2. Run `nix profile install .`
3. Get the error: 
    ```
    error: collision between `/nix/store/zypzcqb8bnrrfxzjwy83y0hicygkcnc5-wp-cli-2.10.0/etc/php.ini' and`/nix/store/kirwfm6y1g5fachkkdbr1fbmyxl3ma25-php-with-extensions-8.3.9/etc/php.ini'    
    ```

### Build log

```
error: builder for '/nix/store/z6cff98cglbj3zaf1j8fg4fcif7f0g9g-nick-default-packages.drv' failed with exit code 25;
       last 10 log lines:
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
       > calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
       > error: collision between `/nix/store/zypzcqb8bnrrfxzjwy83y0hicygkcnc5-wp-cli-2.10.0/etc/php.ini' and `/nix/store/kirwfm6y1g5fachkkdbr1fbmyxl3ma25-php-with-extensions-8.3.9/etc/php.ini'
       For full logs, run 'nix log /nix/store/z6cff98cglbj3zaf1j8fg4fcif7f0g9g-nick-default-packages.drv'.
```

### Additional context
n/a

### Notify maintainers
@peterhoeg 
@drupol 

### Metadata

```console
[user@system:~]$ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326908
