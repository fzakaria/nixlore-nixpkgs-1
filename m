From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Thu, 29 Aug 2024 02:23:56 +0000
Message-ID: <325630.rc1735484782@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1734346997@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1734346997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1735484782
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +assert enablePython -> python3 != null;
> +let
> +  inherit (lib) optionalString optionals optional;
> +  pythonInputs =
> +    optionals enablePython (with python3.pkgs; [ numpy ]) ++ (extraPythonPackages python3.pkgs);
> +
> +  otb-itk = callPackage ./itk_4_13/package.nix { };
> +  otb-shark = shark.override { enableOpenMP = enableOpenMP; };

Thanks @SuperSandro2000 !

By default it is `OFF` [c.f](https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/CMakeLists.txt?ref_type=heads#L182) so I have kept it as it is.
