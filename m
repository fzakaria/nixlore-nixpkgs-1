From: "xscd" <xscd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt-dlp: missing curl impersonation support
Date: Sun, 21 Jul 2024 22:24:22 +0000
Message-ID: <329006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329006
X-GitHub-Login: xscd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

yt-dlp doesnt work with curl-impersonate

### Steps To Reproduce
Steps to reproduce the behavior:
1. use my flake.nix:

```
{
  description = "A simple development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            git
            python312Full
            python312Packages.pyrogram
            python312Packages.tgcrypto
            python312Packages.uvloop
            python312Packages.curl-cffi
            python312Packages.cffi
            curl-impersonate-chrome
            curl-impersonate-ff
            curl-impersonate
            ffmpeg
            yt-dlp
          ];
        };
      }
    );
}
```

2. run `nix develop`
3. run `yt-dlp --list-impersonate-targets`

### Expected behavior
to see targets available
### Screenshots
n/a
### Additional context
the example in curl-impersonate repository works `curl_chrome116 https://www.wikipedia.org`
### Notify maintainers
@mkg20001 @SuperSandro2000 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-23-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/zw7c1kvkyjhgmp98g70bbgda6xgyilam-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329006
