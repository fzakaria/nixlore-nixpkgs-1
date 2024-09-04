From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 04 Sep 2024 19:01:14 +0000
Message-ID: <319126.c2329773287@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2329773287
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.0.3 also fails the test (#276539) https://github.com/NixOS/nixpkgs/pull/276539/checks?check_run_id=19932461278

Alternatively we could merge this since it's tested by OP?

Testing this is relatively easy.

In `flake.nix`:

```nix
inputs.unlocker-test-nixpkgs.url = "github:NixOS/nixpkgs/refs/pull/319126/merge";
```

In `configuration.nix`:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      unl0kr = inputs.unlocker-test-nixpkgs.legacyPackages.${pkgs.system}.unl0kr;
    })
  ];
```

Note that you must have flakes setup and pass `inputs` via `specialArgs` to your NixOS configuration.
