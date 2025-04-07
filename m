From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Mon, 07 Apr 2025 17:50:13 +0000
Message-ID: <390039.rc2031722430@nixpkgs.nixlore.dev>
In-Reply-To: <390039.patch.3ac049fabe8e@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.patch.3ac049fabe8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2031722430
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    sed -i $out/bin/smartsynchronize \
> +      -e '1i#!/bin/bash'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    sed -i '/ --login/d' bin/smartsynchronize.sh

This looks like it could take an explanatory comment.
