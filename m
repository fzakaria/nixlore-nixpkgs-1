From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: init at 1.0.0
Date: Sun, 16 Mar 2025 22:21:50 +0000
Message-ID: <389030.rc1997748944@nixpkgs.nixlore.dev>
In-Reply-To: <389030.rc1997733312@nixpkgs.nixlore.dev>
References: <389030@nixpkgs.nixlore.dev> <389030.rc1997733312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389030#discussion_r1997748944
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

Yeah, thanks for pointing this out. I'll try to follow upstream instructions for now and maybe we can look at disabling the update mechanism completely at a later date.
