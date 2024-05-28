From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 28 May 2024 23:19:23 +0000
Message-ID: <309064.rc1617985826@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591114048@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1617985826
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,42 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  inherit (qt6)

By the way, using `by-name` does not break splicing; _inheriting_ from `qt6` when `callPackage`-ing _would_ break splicing (see #204303).

To adapt the example shown in that issue:
```nix
# test.nix
let
  pkgs = import <nixpkgs> { };
  pkgsCross = pkgs.pkgsCross.aarch64-multiplatform;
  test1 = pkgsCross.callPackage
    ({ qt6, xorg }: {
      q = qt6.qtbase.__spliced;
      x = xorg.libX11.__spliced;
    })
    { };

  test2 = pkgsCross.callPackage
    ({ qtbase, libX11 }: {
      d = qtbase.__spliced;
      x = libX11.__spliced;
    })
    {
      inherit (pkgsCross.qt6) qtbase;
      inherit (pkgsCross.xorg) libX11;
    };
in
{
  # for --json to work
  workingSplices =
    removeAttrs test1 [ "override" "overrideDerivation" ];
  notWorkingSplices =
    removeAttrs test2 [ "override" "overrideDerivation" ];
}
```
`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix eval -f test.nix workingSplices --json | jq`
```json
{
  "q": {
    "buildBuild": "/nix/store/ikqvl8jq0d7vlp25d9zlbh44m4hljahc-qtbase-6.7.1",
    "buildHost": "/nix/store/lfqjxhf4vf6nwz75sjzg1ixqaszzz1ay-qtbase-6.7.1",
    "buildTarget": "/nix/store/lfqjxhf4vf6nwz75sjzg1ixqaszzz1ay-qtbase-6.7.1",
    "hostHost": "/nix/store/b1547ipq4rbzxwccs2x8fh52bw07h8rw-qtbase-aarch64-unknown-linux-gnu-6.7.1",
    "hostTarget": "/nix/store/b1547ipq4rbzxwccs2x8fh52bw07h8rw-qtbase-aarch64-unknown-linux-gnu-6.7.1"
  },
  "x": {
    "buildBuild": "/nix/store/x9fw7rbdb34gq0f8q750kw344lbv9nk1-libX11-1.8.9",
    "buildHost": "/nix/store/x9fw7rbdb34gq0f8q750kw344lbv9nk1-libX11-1.8.9",
    "buildTarget": "/nix/store/x9fw7rbdb34gq0f8q750kw344lbv9nk1-libX11-1.8.9",
    "hostHost": "/nix/store/0ds953302knjk042h2j78pyz851zip5r-libX11-aarch64-unknown-linux-gnu-1.8.9",
    "hostTarget": "/nix/store/0ds953302knjk042h2j78pyz851zip5r-libX11-aarch64-unknown-linux-gnu-1.8.9"
  }
}
```
`NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix eval -f test.nix notWorkingSplices --json | jq`
```
error:
       … while evaluating attribute 'd'
         at /home/jelly3781/Desktop/test.nix:13:7:
           12|     ({ qtbase, libX11 }: {
           13|       d = qtbase.__spliced;
             |       ^
           14|       x = libX11.__spliced;

       error: attribute '__spliced' missing
       at /home/jelly3781/Desktop/test.nix:13:11:
           12|     ({ qtbase, libX11 }: {
           13|       d = qtbase.__spliced;
             |           ^
           14|       x = libX11.__spliced;
```
So I consider this is a non-issue, splicing works regardless of the `callPackage` used.
