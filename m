From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Sun, 30 Mar 2025 20:19:50 +0000
Message-ID: <305958.rc2020244054@nixpkgs.nixlore.dev>
In-Reply-To: <305958.patch.074ab499fa30@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.patch.074ab499fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2020244054
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -691,6 +706,22 @@ stdenv.mkDerivation ({
> [...]
> +          inherit (drv) meta LANG buildInputs;
> +          phases = ["unpackPhase" "patchPhase" "buildPhase"];
> +          buildPhase = ''
> +            mkdir $out
> +            runHook preCheck
> +            ${drv.test}/bin/${testExe} $checkFlags ${lib.concatStringsSep " " testFlags} 2> >(tee $out/test-stderr) | tee $out/test-stdout
> +            runHook postCheck
> +          '';

It's kind of odd to run the "check" stuff in the buildPhase. Can we just rename that?

Also, let's make it a tiny bit more semantically correct and put the mkdir into installPhase.

```suggestion
          phases = ["unpackPhase" "patchPhase" "checkPhase" "installPhase"];
          checkPhase = ''
            runHook preCheck
            ${drv.test}/bin/${testExe} $checkFlags ${lib.concatStringsSep " " testFlags} 2> >(tee $out/test-stderr) | tee $out/test-stdout
            runHook postCheck
          '';
          installPhase = "mkdir $out";
```
