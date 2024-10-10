From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 15:25:47 +0000
Message-ID: <345554.rc1795674422@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795187926@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795187926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795674422
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
> +  ];
> +
> +  doCheck = false;
> +  passthru = {
> +    tests.pytest = callPackage ./tests.nix { };

Inline as using `checkPhase` of the original derivation or inline as putting the test derivation inline in `passthru`?

I liked the approach that I can work on the derivation without the need of running tests. Based on https://nixos.org/manual/nixpkgs/stable/#var-meta-tests-packages:

> Prefer passthru.tests for tests that are introduced in nixpkgs because:
> 
> passthru.tests tests the ‘real’ package, independently from the environment in which it was built
> 
> we can run passthru.tests independently
> 
> installCheckPhase adds overhead to each build
