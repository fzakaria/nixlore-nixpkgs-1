From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Sat, 12 Jul 2025 01:39:47 +0000
Message-ID: <424406.rc2202227785@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2202227785
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      license = lib.licenses.mit;
> +      mainProgram = "templ";
> +      maintainers = with lib.maintainers; [
> +        luleyleo
> +      ];
> +    };
> +  };
> +in

You don't need to re-declare the entire package. Use overrides

```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  pcsclite,
  pkg-config,
  stdenv,
  templ,
}:
let
  templFoks = templ.overrideAttrs (old: {
    pname = "templ-foks";
    version = "0.3.833";

    src = old.src.override {
      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
    };

    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
  });
in
```
