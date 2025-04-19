From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Sat, 19 Apr 2025 23:19:22 +0000
Message-ID: <400194.rc2051598538@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.d6413ba43682@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.d6413ba43682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2051598538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -411,6 +411,7 @@ in
>    domination = handleTest ./domination.nix { };
>    dovecot = handleTest ./dovecot.nix { };
>    drawterm = discoverTests (import ./drawterm.nix);
> +  draupnir = runTest ./matrix/draupnir.nix;

```suggestion
  draupnir = runTest ./matrix/draupnir.nix;
  draupnir-with-pantalaimon = runTest {
    imports = [ ./matrix/draupnir.nix };
    _module.args.withPantalaimon = true;
  };
```

That way we can provide a variant for both scenarios.
