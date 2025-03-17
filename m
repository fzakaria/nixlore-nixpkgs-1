From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: init at 1.0.0
Date: Mon, 17 Mar 2025 00:49:53 +0000
Message-ID: <389030.rc1997797914@nixpkgs.nixlore.dev>
In-Reply-To: <389030.rc1997733312@nixpkgs.nixlore.dev>
References: <389030@nixpkgs.nixlore.dev> <389030.rc1997733312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389030#discussion_r1997797914
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/spacetime";
> +  versionCheckProgramArg = "--version";
> +
> +  postInstall = ''
> +    mv $out/bin/spacetimedb-cli $out/bin/spacetime

After some further testing, I feel like we can just avoid packaging spacetimedb-update and just use the current version of spacetimedb-cli directly. This way we avoid having to manage versions through spacetimedb-update and just use the installed version.
