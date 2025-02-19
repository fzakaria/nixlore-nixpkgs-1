From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbx: Mark broken on python >= 3.12
Date: Wed, 19 Feb 2025 20:03:02 +0000
Message-ID: <383459.rc1962301485@nixpkgs.nixlore.dev>
In-Reply-To: <383459.patch.c0ad662d81b6@nixpkgs.nixlore.dev>
References: <383459@nixpkgs.nixlore.dev> <383459.patch.c0ad662d81b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383459#discussion_r1962301485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbx/package.nix b/pkgs/by-name/db/dbx/package.nix
> @@ -106,11 +106,12 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      description = "CLI tool for advanced Databricks jobs management";
>      homepage = "https://github.com/databrickslabs/dbx";
>      changelog = "https://github.com/databrickslabs/dbx/blob/v${version}/CHANGELOG.md";
> -    license = licenses.databricks-dbx;
> -    maintainers = with maintainers; [ GuillaumeDesforges ];
> +    license = lib.licenses.databricks-dbx;
> +    maintainers = with lib.maintainers; [ GuillaumeDesforges ];
> +    broken = lib.versionAtLeast python.version "3.12"; # Depends on python.impl which was removed in 3.12

Where is it using that? I grepped through the source code and couldn't find any code referencing impl.
