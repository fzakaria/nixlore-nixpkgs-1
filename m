From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.ezdxf: 1.3.2 -> 1.4.3, add updateScript, add withGui argument
Date: Thu, 11 Dec 2025 13:28:25 +0000
Message-ID: <393920.rc2610591785@nixpkgs.nixlore.dev>
In-Reply-To: <393920.patch.e399337de652@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev> <393920.patch.e399337de652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920#discussion_r2610591785
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
> @@ -87,6 +88,11 @@ buildPythonPackage rec {
>      }/fonts" fonts/librecad
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +    allowedVersions = "^[0-9]+\\.[0-9]+\\.[0-9]+$";
> +  };

This is not needed on GitHub based packages. For both `nixpkgs-review` and `nix-update`, updating such packages with such version schemes is trivial.
