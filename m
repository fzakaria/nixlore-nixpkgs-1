From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Mon, 16 Dec 2024 19:14:47 +0000
Message-ID: <328890.rc1887366289@nixpkgs.nixlore.dev>
In-Reply-To: <328890.rc1885915001@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev> <328890.rc1885915001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#discussion_r1887366289
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix b/nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix
> @@ -0,0 +1,60 @@
> [...]
> +  wrapperLib = stdenv.mkDerivation {
> +    name = "${pname}-${version}-wrapper-lib";
> +
> +    src = builtins.path {
> +      name = "${pname}-${version}-wrapper-lib-source";
> +      path = ./.;
> +      filter = path: type: baseNameOf path == wrapperLibSource;
> +    };

Ah, makes sense, thanks for the tip! Done.
