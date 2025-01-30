From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Thu, 30 Jan 2025 14:25:23 +0000
Message-ID: <377938.rc1935701446@nixpkgs.nixlore.dev>
In-Reply-To: <377938@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1935701446
X-GitHub-Login: Defelo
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

Why not just `lib.getExe perl`?
