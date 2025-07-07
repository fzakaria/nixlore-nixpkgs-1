From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] malloc improvements
Date: Mon, 07 Jul 2025 05:59:44 +0000
Message-ID: <423081.rc2189043809@nixpkgs.nixlore.dev>
In-Reply-To: <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev> <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081#discussion_r2189043809
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    '';
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  checkPhase = ''
> +    for testBin in bin/**/release/**/*-test ; do
> +      test -x $testBin && $testBin
> +    done
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    for testBin in bin/**/release/**/*-test ; do
      test -x $testBin && $testBin
    done
    runHook postCheck
  '';
```
