From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver-bin: add darwin support
Date: Sun, 16 Jun 2024 10:55:31 +0000
Message-ID: <320205.r2121325004@nixpkgs.nixlore.dev>
In-Reply-To: <320205@nixpkgs.nixlore.dev>
References: <320205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320205#pullrequestreview-2121325004
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your first contribution, it is much appreciated! Linux build is still good, but unfortunately I can't test it on darwin. Feel free to [add yourself as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) if you want to.

The code looks correct to me, but I think it would be cleaner if we had only 1 big `mkDerivation` call and used `lib.optional` to conditionally include darwin/linux specific things. Some examples of this refactor:

```nix
  sourceRoot = lib.optional stdenv.isDarwin "dbeaver.app";

  nativeBuildInputs = [
    makeWrapper
  ] ++ lib.optionals (!stdenvNoCC.isDarwin) [
    gnused
    wrapGAppsHook3
    autoPatchelfHook
  ] ++ lib.optionals stdenvNoCC.isDarwin [
    undmg
  ];
```

Also while you're at it, could you format the code with `nixfmt-rfc-style`?
