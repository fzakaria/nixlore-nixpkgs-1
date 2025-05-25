From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Sun, 25 May 2025 14:19:58 +0000
Message-ID: <410796.c2907853738@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2907853738
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions

Using multiple attribute names seems to be the largest and most favorable pattern for multiple versions in Nixpkgs. Here's some examples:
- https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/tools/audio/beets/default.nix
- https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ui/uiua/package.nix

Here's how you can get a list of packages ending in unstable or git:
```sh
nix-instantiate --eval --expr "builtins.attrNames (import <nixpkgs> {})" --json | jq '.[]' -r | rg '(-|_)(unstable|git)$'
```
