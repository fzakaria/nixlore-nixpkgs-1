From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 16 Jan 2024 01:50:43 +0000
Message-ID: <279285.rc1452848561@nixpkgs.nixlore.dev>
In-Reply-To: <279285.patch.302dc9deb2f5@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev> <279285.patch.302dc9deb2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#discussion_r1452848561
X-GitHub-Login: matt-snider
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

I think you could just replace it with `jdtls_base_path = "$out/share/java/jdtls"` right? The `Path()` part shouldn't be necessary
