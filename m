From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 13:02:20 +0000
Message-ID: <295600.rc1530324250@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530324250
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

By the way, I take it you used https://github.com/jtojnar/nixpkgs-hammering?

It looks handy, I'd love to use it, but I'm probably missing a trick, can you share your commands on how to use it on this derivation, I get

```
[daniel@laptop:~/Source/nixpkgs]$ nix run github:jtojnar/nixpkgs-hammering protonmail-bridge-gui
warning: unknown experimental feature 'configurable-impure-env'
When evaluating attribute ‘protonmail-bridge-gui’:
warning: EvalError
Cannot evaluate attribute ‘protonmail-bridge-gui’ in ‘/nix/store/kpp5lpaykmyzfw5ml14ikjmdv3hipbpw-nixpkgs’.
notice: no-build-output
‘protonmail-bridge-gui’ has not yet been built. Checks that rely on the presence of build logs are skipped.
```
