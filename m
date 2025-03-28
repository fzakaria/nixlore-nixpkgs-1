From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rembg, rembg: init at 2.0.62
Date: Fri, 28 Mar 2025 10:41:39 +0000
Message-ID: <383654.rc2018375754@nixpkgs.nixlore.dev>
In-Reply-To: <383654.rc2018163455@nixpkgs.nixlore.dev>
References: <383654@nixpkgs.nixlore.dev> <383654.rc2018163455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383654#discussion_r2018375754
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  preConfigure = ''
> +    export NUMBA_CACHE_DIR="$(mktemp -d)"
> +  '';
> +
> +  postInstall = lib.optionalString (!withCli) "rm -r $out/bin";
> +
> +  nativeCheckInputs = lib.optional withCli versionCheckHook;

Yes, there is only one
