From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Sun, 11 Feb 2024 22:53:58 +0000
Message-ID: <286399.rc1485681761@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1485681761
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -31,12 +28,61 @@ let
> [...]
> +    in {
> +      name = "fail-${name}";
> +      path = if eval.success then typeSucceeds else typeFails;
> +    };
> +
> +  runBuildTests = (lib.flip lib.pipe) [
> +    lib.attrsToList
> +    (builtins.map ({ name, value }: value name))

```suggestion
    (lib.mapAttrsToList (name: value: value name))
```

Also this could use a small explanation on the `name`-currying approach, also atop `shouldPass` and `shouldFail`.
