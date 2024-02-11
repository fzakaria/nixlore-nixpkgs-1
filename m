From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Sun, 11 Feb 2024 22:50:20 +0000
Message-ID: <286399.rc1485681206@nixpkgs.nixlore.dev>
In-Reply-To: <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.patch.8b2d86b982c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1485681206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -31,12 +28,61 @@ let
>      fi
>    '';
>  
> -  runBuildTests = tests: pkgs.linkFarm "nixpkgs-pkgs-lib-format-tests" (mapAttrsToList (name: value: { inherit name; path = runBuildTest name value; }) (filterAttrs (name: value: value != null) tests));
> +  # use this to check for proper serialization
> +  shouldPass = format: input: expected: name: {

```suggestion
  shouldPass = { format, input, expected }: name: {
```

This does make it a bit more verbose, but adds a lot of clarity about which argument means what. Furthermore it makes adding future arguments easier if necessary.
