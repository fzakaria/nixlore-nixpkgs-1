From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Wed, 18 Dec 2024 07:00:47 +0000
Message-ID: <348045.c2550507775@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2550507775
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not being of more help, can't test on MacOS.

As a workaround for now, is it possible to revert the changes in https://github.com/NixOS/nixpkgs/pull/283813 with an overlay like the following?

```nix
final: prev:

{
  sioyek = prev.sioyek.overrideAttrs (previousAttrs: {
    src = final.fetchFromGitHub {
      owner = "ahrm";
      repo = "sioyek";
      rev = "v2.0.0";
      sha256 = "sha256-GFZaTXJhoBB+rSe7Qk6H6FZJVXr3nO9XgM+LAbS4te4=";
    };
    buildInputs = builtins.filter (pkg: final.lib.getName pkg != "qtspeech")
      previousAttrs.buildInputs or [ ];
  });
}
```

If I remember correctly, the changes to the build were fairly minimal. If there are problems due to the `qt5` -> `qt6` change, an overlay like [this](https://github.com/stephen-huan/nixos-config/blob/033df253bf68790bd07dcddba0cdc8d824e2cfba/overlays/sioyek.nix) might work (again, untested).

```nix
final: prev:

let
  sioyek' = prev.sioyek.overrideAttrs (previousAttrs: {
    src = final.fetchFromGitHub {
      owner = "ahrm";
      repo = "sioyek";
      rev = "v2.0.0";
      sha256 = "sha256-GFZaTXJhoBB+rSe7Qk6H6FZJVXr3nO9XgM+LAbS4te4=";
    };
    buildInputs = builtins.filter (pkg: final.lib.getName pkg != "qtspeech")
      previousAttrs.buildInputs or [ ];
  });
in
{
  sioyek = final.qt5.callPackage sioyek'.override { };
}
```

If you're up for it, I would review a change that adds a separate Darwin derivation like what we do for [signal-desktop](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/si/signal-desktop/package.nix). 

> With this: can we merge this PR?

Neither I nor xyven1 (I think) have merge permissions, so you can play the waiting game or ping one of the participants here who do. Or you can post on one of the NixOS discourse PR review threads like I did in https://github.com/NixOS/nixpkgs/pull/283813#pullrequestreview-2350442815.
