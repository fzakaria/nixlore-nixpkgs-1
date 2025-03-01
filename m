From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use database port for psql immich.nix
Date: Sat, 01 Mar 2025 11:51:37 +0000
Message-ID: <368575.rc1976393529@nixpkgs.nixlore.dev>
In-Reply-To: <368575.rc1931295401@nixpkgs.nixlore.dev>
References: <368575@nixpkgs.nixlore.dev> <368575.rc1931295401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368575#discussion_r1976393529
X-GitHub-Login: wolfgangwalther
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

I don't think so. PostgreSQL takes a **folder** as the host for unix sockets. It then looks up the specific socket up by... port, which is part of the filename. So you still need the port to find the right socket.
