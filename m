From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Sat, 19 Apr 2025 23:18:14 +0000
Message-ID: <400194.rc2051598357@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.d6413ba43682@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.d6413ba43682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2051598357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/draupnir.nix b/nixos/tests/matrix/draupnir.nix
> @@ -0,0 +1,239 @@
> +{
> +  pkgs,

```suggestion
  pkgs,
  withPantalaimon ? false
```

Can we make the pantalaimon parts optional? 

Since this test was written libolm has been marked vulnerable due to various issues around its maintenance, and we want the test to be built by hydra or r-ryantm, which will not happen if it transitively depends on libolm.

This would mean to make all the pantalaimon specific configuration conditional on that variable.
