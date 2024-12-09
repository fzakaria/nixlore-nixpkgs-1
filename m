From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Mon, 09 Dec 2024 18:46:47 +0000
Message-ID: <351933.rc1876502764@nixpkgs.nixlore.dev>
In-Reply-To: <351933.rc1874599988@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.rc1874599988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1876502764
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marytts/package.nix b/pkgs/by-name/ma/marytts/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    # We skip the GUI installer since frankly it is a PITA to get to work with a hardened systemd service,
> +    # and the imperative installation paradigm is not ideal either way while using Nix.
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.nixos = nixosTests.marytts;

> I'm pretty sure this is unnecessary

To prevent OfBorg from always failing on PRs, it is. [Here's](https://github.com/NixOS/nixpkgs/runs/32917973101) the log of a previous commit in this PR where exactly what I described happened -- and I am sure you will see the same for every package you've listed here

>  I've never put that around a nixosTest or seen it used before

That doesn't mean it isn't a good addition. It *is* also used in a number of places through out the tree. [Here's](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+tests+%3D+lib.optionalAttrs+stdenv.hostPlatform.isLinux&type=code) some from a quick search
