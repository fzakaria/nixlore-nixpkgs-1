From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Thu, 03 Jul 2025 21:47:01 +0000
Message-ID: <422133.rc2183797840@nixpkgs.nixlore.dev>
In-Reply-To: <422133.patch.ca232376ae70@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev> <422133.patch.ca232376ae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133#discussion_r2183797840
X-GitHub-Login: philiptaron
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

This can be whatever we want, right? Like, say, `passthru.updateScript = ./update.sh`?
