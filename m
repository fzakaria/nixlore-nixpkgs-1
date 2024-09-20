From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages: some cleanup
Date: Fri, 20 Sep 2024 20:20:23 +0000
Message-ID: <343309.rc1769209737@nixpkgs.nixlore.dev>
In-Reply-To: <343309@nixpkgs.nixlore.dev>
References: <343309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343309#discussion_r1769209737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plv8/default.nix b/pkgs/servers/sql/postgresql/ext/plv8/default.nix
> @@ -48,26 +49,13 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  postInstall = ''
> -    # Move the redirected to proper directory.
> -    # There appear to be no references to the install directories
> -    # so changing them does not cause issues.
> -    mv "$out/nix/store"/*/* "$out"
> -    rmdir "$out/nix/store"/* "$out/nix/store" "$out/nix"
> -  '';

Generalizing this approach in a setup-hook could also be an alternative option.
