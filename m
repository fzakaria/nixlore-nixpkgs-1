From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:24:50 +0000
Message-ID: <346043.rc1786903922@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786248721@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786248721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786903922
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23887,6 +23887,17 @@ with pkgs;
> [...]
> +
> +  atf = callPackage ../by-name/at/atf/package.nix {
> +    stdenv =
> +      # atf is a dependency of libiconv. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
> +      if stdenv.hostPlatform.isDarwin then
> +        darwin.bootstrapStdenv
> +      else
> +        stdenv;

All a bootstrap stdenv does is not propagate any packages. ATF can’t use a regular stdenv on Darwin because otherwise the SDK in the stdenv would propagate libiconv, which depends on ATF for tests.
