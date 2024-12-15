From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Sun, 15 Dec 2024 22:44:50 +0000
Message-ID: <328890.rc1885915045@nixpkgs.nixlore.dev>
In-Reply-To: <328890.patch.4e3840d5a100@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.patch.4e3840d5a100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1885915045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
> @@ -0,0 +1,60 @@
> [...]
> +      name = "${pname}-${version}-wrapper-lib-source";
> +      path = ./.;
> +      filter = path: type: baseNameOf path == wrapperLibSource;
> +    };
> +
> +    postPatch = ''
> +      substitute ${wrapperLibSource} lib.c --subst-var-by to "${capDacOverrideWrapperDir}/espanso"
> +      cc -fPIC -shared lib.c -o ${wrapperLibName}

cc belongs into buildPhase
