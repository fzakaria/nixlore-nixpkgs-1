From: "ch4og" <ch4og@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alloy: use bash variable to fix overriding
Date: Fri, 25 Apr 2025 12:48:23 +0000
Message-ID: <401731.c2830339416@nixpkgs.nixlore.dev>
In-Reply-To: <401731@nixpkgs.nixlore.dev>
References: <401731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401731#issuecomment-2830339416
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Example:

shell.nix:
```nix
{
  pkgs ? import <nixpkgs> { },
}:
let
  alloy6 = pkgs.alloy6.overrideAttrs (old: {
    version = "6.2.0";
    src = pkgs.fetchurl {
      url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v6.2.0/org.alloytools.alloy.dist.jar";
      sha256 = "13dpxl0ri6ldcaaa60n75lj8ls3fmghw8d8lqv3xzglkpjsir33b";
    };
  });
in
pkgs.mkShell {
  buildInputs = [
    alloy6
  ];
  shellHook = ''
    alloy6 --version
  '';
  # for 6.2.0 replace shellHook with `alloy6 version` because of new syntax
}

```
Current master:
```sh
$ nix-shell
6.1.0.202111031525
```
With this PR:
```sh
$ nix-shell
6.2.0
```
Note: syntax for getting version on alloy 6.2.0 changed from `alloy6 --version` to `alloy6 version`, that's why shellHook should be a bit different in second example shell.
