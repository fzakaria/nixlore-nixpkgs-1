From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Fri, 04 Jul 2025 06:35:53 +0000
Message-ID: <422133.rc2184533839@nixpkgs.nixlore.dev>
In-Reply-To: <422133.rc2183797840@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev> <422133.rc2183797840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133#discussion_r2184533839
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -56,11 +49,22 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional withUnixODBC "--with-unixodbc=${unixODBC}";
>  
> -  meta = with lib; {
> +  passthru =
> +    {
> +      updateScript = nix-update-script {
> +        extraArgs = [ "--version-regex=^REL-(\\d+)_(\\d+)_(\\d+)$" ];
> +      };

Yes. I assume there are some convention on what the script does when called, but haven't looked.
