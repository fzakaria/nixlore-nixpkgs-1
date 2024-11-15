From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qgis: MIME types are missing
Date: Fri, 15 Nov 2024 18:49:51 +0000
Message-ID: <356249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356249
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

QGIS [defines](https://github.com/qgis/QGIS/blob/final-3_36_3/debian/qgis.xml) several MIME types such as `application/x-qgis-project` and `application/x-esri-shape`, but these are missing in NixOS.

## Steps To Reproduce

1. Install QGIS:

    ```nix
    environment.systemPackages = [ pkgs.qgis ];
    ```

1. Acquire a sample QGIS file:

    ```bash
    wget 'https://github.com/qgis/QGIS/raw/refs/tags/final-3_36_3/tests/testdata/projects/good_layers_test.qgs'
    ```

1. Query its MIME type:

    ```console
    $ xdg-mime query filetype 'good_layers_test.qgs'
    text/html
    ```

## Expected behavior

Compare with Ubuntu:

```console
$ podman run --rm --interactive --tty ubuntu:24.04 bash
# apt update && apt install qgis wget xdg-utils
# wget 'https://github.com/qgis/QGIS/raw/refs/tags/final-3_36_3/tests/testdata/projects/good_layers_test.qgs'
# xdg-mime query filetype 'good_layers_test.qgs'
application/x-qgis-layer-settings
```

## Additional context

The practical impact of this is that QGIS projects open in the wrong application.

## Metadata

```console
$ nix-shell --packages 'nix-info' --run 'nix-info --markdown'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.05 (Uakari), 24.05.6565.689fed12a013`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nix-math, nixos-24.05, nixos-hardware, nixseparatedebuginfod"`
 - channels(user): `"community-vscode-extensions, home-manager-23.11.tar.gz, nix-colors, rust-overlay, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Notify maintainers

@NixOS/geospatial @lsix 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356249
