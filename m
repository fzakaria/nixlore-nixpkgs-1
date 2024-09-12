From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: servo at 0-unstable-2024-09-09
Date: Thu, 12 Sep 2024 10:43:50 +0000
Message-ID: <337781.rc1756608548@nixpkgs.nixlore.dev>
In-Reply-To: <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
References: <337781@nixpkgs.nixlore.dev> <337781.patch.480915cd1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337781#discussion_r1756608548
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  # Remap absolute path between modules to include SEMVER
> +  # set `HOME` to a temp dir for write access
> +  # Fix invalid option errors during linking (https://github.com/mozilla/nixpkgs-mozilla/commit/c72ff151a3e25f14182569679ed4cd22ef352328)
> +  configurePhase = ''
> +    sed -i -e 's/\/style\//\/style-0.0.1\//g' ../cargo-vendor-dir/servo_atoms-0.0.1/build.rs
> +    export HOME=$TMPDIR
> +    unset AS
> +  '';

We should add the {pre,post} hooks whenever we override a phase.

```suggestion
  configurePhase = ''
    runHook preConfigure

    sed -i -e 's/\/style\//\/style-0.0.1\//g' ../cargo-vendor-dir/servo_atoms-0.0.1/build.rs
    export HOME=$TMPDIR
    unset AS

    runHook postConfigure
  '';
```

I don't know if overriding `configurePhase` is necessary here, though. Can't we just directly use `preConfigure` instead?
