From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Thu, 29 Feb 2024 00:14:35 +0000
Message-ID: <286399.rc1506827063@nixpkgs.nixlore.dev>
In-Reply-To: <286399.rc1485681761@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.rc1485681761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1506827063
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

Ohh I didn't realise one could create such inline links to code for PRs, this is a neat way to show changes done!
