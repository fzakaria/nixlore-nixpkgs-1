From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 13:01:14 +0000
Message-ID: <421125.rc2429079311@nixpkgs.nixlore.dev>
In-Reply-To: <421125.rc2428380171@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.rc2428380171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2429079311
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

Here's an example:

```nix
(import ./. {}).callPackage (
{
  stdenv,
  fetchFromGitHub,
}:
stdenv.mkDerivation {
  name = "test";
  srcs = [
    (fetchFromGitHub {
      owner = "nobody";
      repo = "doesntmatter";
      tag = "1.2.3";
    })
    (fetchFromGitHub {
      owner = "nobody";
      repo = "doesntreallymatter";
      tag = "3.2.1";
    })
  ];
}) {}
```

You get a list of lists in `purls`:
```shell
% nix eval -f example.nix meta.identifiers.purls
[ [ "pkg:github/nobody/doesntmatter@1.2.3" ] [ "pkg:github/nobody/doesntreallymatter@3.2.1" ] ]
```

And you can find examples in some existing packages:
```nix
nix-repl> :p ocs-url.meta.identifiers.purls
[
  [ "pkg:generic/ocs-url?vcs_url=https://www.opencode.net/dfn2/ocs-url.git@release-3.1.0" ]
  [ "pkg:generic/qtil?vcs_url=https://github.com/akiraohgaki/qtil@v0.4.0" ]
]

nix-repl> :p iaito.meta.identifiers.purls
[
  [ "pkg:github/radareorg/iaito@6.0.0" ]
  [ "pkg:github/radareorg/iaito-translations@e66b3a962a7fc7dfd730764180011ecffbb206bf" ]
]
```

Also, you're checking for `null` when `purls` ends ups defaulting to an empty list, which leads to:
```nix
nix-repl> :p pulumi-bin.meta.identifiers.purls
[
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
  [ ]
]
```
