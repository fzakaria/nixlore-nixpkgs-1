From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.97 -> 0.98.2
Date: Mon, 29 Apr 2024 20:17:47 +0000
Message-ID: <307538.rc1583694707@nixpkgs.nixlore.dev>
In-Reply-To: <307538.rc1582544669@nixpkgs.nixlore.dev>
References: <307538@nixpkgs.nixlore.dev> <307538.rc1582544669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307538#discussion_r1583694707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -45,13 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"
> -    runHook postInstallCheck
> -  '';
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +  };

Yes, it is fine.

As I have explained before, `installCheckPhase` is meant to run checks provided by the upstream package developer. The difference between `checkPhase` and `installCheckPhase` is that `installCheckPhase` runs after installation while `checkPhase` runs after build.

Custom scripts are better suited to `passthru.tests`.
