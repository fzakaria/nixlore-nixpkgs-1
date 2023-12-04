From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.eliom: 10.1.0 -> 10.1.2
Date: Mon, 04 Dec 2023 17:55:04 +0000
Message-ID: <272081.rc1414279836@nixpkgs.nixlore.dev>
In-Reply-To: <272081.patch.14ab6dd0773d@nixpkgs.nixlore.dev>
References: <272081@nixpkgs.nixlore.dev> <272081.patch.14ab6dd0773d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272081#discussion_r1414279836
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
> @@ -20,23 +17,20 @@
> [...]
> +    hash = "sha256-Cxwp534ADUO7AHnxZnGsrqxGDkhcJ314M5wytO4e8/0=";
>    };
>  
>    nativeBuildInputs = [
> -    ocaml
>      which
> -    findlib
>      opaline

`opaline` might not be needed any longer. Just remove the `installPhase` that refers to it and let `buildDunePackage` do the rest.
