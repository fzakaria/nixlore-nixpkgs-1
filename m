From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `weechatScripts.weechat-matrix`: `/upload <file>` doesn't work
Date: Wed, 24 Apr 2024 14:31:59 +0000
Message-ID: <306551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306551
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the `weechat-matrix` script, `/upload <file>` errors with:
`Error with command 'Error with command 'matrix_upload'`
I'm not sure, but it could be because `weechat-matrix` [assumes it's installed under `PATH`.](https://github.com/poljar/weechat-matrix?tab=readme-ov-file#uploading-files)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install [weechat](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=weechat)
2. Install [weechatScripts.weechat-matrix](https://search.nixos.org/packages?channel=unstable&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22weechatScripts%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=weechat)
3. Connect to a channel, and try `/upload /path/to/file`

### Expected behavior
I expected it to properly upload the file.

### Screenshots
N/A

### Additional context
This is how I setup `weechat` in my dots.
```nix
    (weechat.override {
      configure = { ... }: {
        scripts = with pkgs.weechatScripts; [
          # ..
          weechat-matrix
          # ...
        ];
      };
    })
```
### Notify maintainers

@tilpner @emilazy

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231127.8cfef69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, unstable"`
 - channels(bwkam): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/bwkam/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306551
