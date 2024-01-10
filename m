From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: set the nixos version suffix to a fixed value
Date: Wed, 10 Jan 2024 16:06:59 +0000
Message-ID: <280015.rc1447599631@nixpkgs.nixlore.dev>
In-Reply-To: <280015.patch.84d1c5301d1e@nixpkgs.nixlore.dev>
References: <280015@nixpkgs.nixlore.dev> <280015.patch.84d1c5301d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280015#discussion_r1447599631
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
> @@ -17,7 +17,10 @@ in
>        # for external modules that test with e.g. testers.nixosTest and rely on that
>        # version number.
>        config.system.nixos.revision = mkForce "constant-nixos-revision";
> -    }
>  
> +      # Avoid getting different hashes for test runs between classical nix and flake-enabled nix.

```suggestion
      # Avoid getting different hashes for test runs between the traditional entrypoints and flake entrypoints.
```

It's not a property of Nix. A flakes "enabled" Nix can evaluate expressions that use the traditional entrypoints, such as `eval-config.nix` or `nixos/lib`.
