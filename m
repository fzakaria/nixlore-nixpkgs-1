From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Sun, 08 Dec 2024 02:38:38 +0000
Message-ID: <351933.rc1874599988@nixpkgs.nixlore.dev>
In-Reply-To: <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.patch.b1b06dcf1492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1874599988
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

```suggestion
  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
    nixos = nixosTests.marytts;
  };
```
Lets make sure this isn't attempted by OfBorg on incompatible platforms
