From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 16 Jan 2024 17:51:35 +0000
Message-ID: <279285.rc1453773411@nixpkgs.nixlore.dev>
In-Reply-To: <279285.rc1452848561@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev> <279285.rc1452848561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#discussion_r1453773411
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
> @@ -1,102 +1,56 @@
> [...]
> -  nativeBuildInputs = [
> -    makeWrapper
> -  ];
> +  postPatch = ''
> +    # We store the plugins, config, and features folder in different locations
> +    # than in the original package.
> +    substituteInPlace bin/jdtls.py \
> +      --replace "jdtls_base_path = Path(__file__).parent.parent" "jdtls_base_path = Path(\"$out/share/java/jdtls/\")"

The rest of the code expects `jdtls_base_path` to be a `Path` as they use the `/` operator to join paths, so it can't just be `_typeshed.AnyPath`.
