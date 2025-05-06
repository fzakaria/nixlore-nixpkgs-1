From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Tue, 06 May 2025 16:27:10 +0000
Message-ID: <404027.rc2075850129@nixpkgs.nixlore.dev>
In-Reply-To: <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev> <404027.patch.c4381dafbc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#discussion_r2075850129
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
> @@ -0,0 +1,134 @@
> [...]
> +    runHook preInstall
> +
> +    for f in script_omni_*; do
> +      patchShebangs $f
> +    done
> +
> +    #mkdir -p $out/share/postgresql/extension
> +    cmake --build . --target install_extensions

@wolfgangwalther This is the step that fails
