From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: pkgs.formats version of lib.generators.toINIWithGlobalSection
Date: Mon, 12 Feb 2024 17:04:39 +0000
Message-ID: <286399.rc1486502614@nixpkgs.nixlore.dev>
In-Reply-To: <286399.rc1485681761@nixpkgs.nixlore.dev>
References: <286399@nixpkgs.nixlore.dev> <286399.rc1485681761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286399#discussion_r1486502614
X-GitHub-Login: benaryorg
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

I'll resolve this considering I added this:

https://github.com/NixOS/nixpkgs/blob/14b6354312cfa95dcd6592e4b45121f41a9fbae9/pkgs/pkgs-lib/tests/formats.nix#L39

and this:

https://github.com/NixOS/nixpkgs/blob/14b6354312cfa95dcd6592e4b45121f41a9fbae9/pkgs/pkgs-lib/tests/formats.nix#L78-L80

If you feel like more is necessary, just reopen this ;-)
