From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: add missing `x2t.js`
Date: Mon, 16 Dec 2024 04:50:54 +0000
Message-ID: <365126.rc1886166524@nixpkgs.nixlore.dev>
In-Reply-To: <365126.rc1885015964@nixpkgs.nixlore.dev>
References: <365126@nixpkgs.nixlore.dev> <365126.rc1885015964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365126#discussion_r1886166524
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -59,6 +61,17 @@ let
> [...]
> +  x2t_version = "v7.3+1";
> +  x2t = fetchurl {
> +    url = "https://github.com/cryptpad/onlyoffice-x2t-wasm/releases/download/${x2t_version}/x2t.zip";
> +    hash = "sha256-hrbxrI8RC1pBatGZ76TAiVfUbZid7+eRuXk6lmz7OgQ=";
> +  };
> +  x2t_install = ''
> +    local X2T_DIR=$out_cryptpad/www/common/onlyoffice/dist/x2t
> +    ${lib.getExe unzip} ${x2t} -d "$X2T_DIR"

Good point. I think this is correct: this is a build step that runs on the build machine, not the target architecture. That said, I see we're already specifying other stuff (like `rdfind`) in `nativeBuildInputs`, so I'll change this to match.
