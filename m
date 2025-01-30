From: "joshainglis" <joshainglis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 16:15:16 +0000
Message-ID: <377938.rc1935891669@nixpkgs.nixlore.dev>
In-Reply-To: <377938.rc1935701446@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.rc1935701446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1935891669
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl/default.nix b/pkgs/servers/sql/postgresql/ext/pgddl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-W3G6TGtkj+zXXdGZZR0bmZhsLuFJvuGTlDoo8kL8sf0=";
> +  };
> +
> +  buildInputs = [ perl ];
> +
> +  patches = [
> +    (replaceVars ./0001-replace-shebangs.diff {
> +      perl = lib.getExe' perl "perl";

Just personal preference. Feels more explicit. Happy to use the single arg version in future if that's preferred. For now I'm going to get rid of this and try the patchShebang func.
