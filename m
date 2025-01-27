From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use database port for psql immich.nix
Date: Mon, 27 Jan 2025 23:02:18 +0000
Message-ID: <368575.rc1931295401@nixpkgs.nixlore.dev>
In-Reply-To: <368575.patch.a0757cba028d@nixpkgs.nixlore.dev>
References: <368575@nixpkgs.nixlore.dev> <368575.patch.a0757cba028d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368575#discussion_r1931295401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -253,7 +253,7 @@ in
>        in
>        [
>          ''
> -          ${lib.getExe' config.services.postgresql.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
> +          ${lib.getExe' config.services.postgresql.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"

```suggestion
          ${lib.getExe' config.services.postgresql.package "psql"} -h "/run/postgresql" -d "${cfg.database.name}" -f "${sqlFile}"
```
should work regardless of the port
