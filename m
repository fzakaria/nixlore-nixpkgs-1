From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Thu, 30 Jan 2025 00:20:01 +0000
Message-ID: <365218.rc1934840193@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934330925@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934330925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1934840193
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +        script = "${pkgs.nodejs_22}/bin/node ${cfg.package}/web-app";
> +      };
> +
> +      services.postgresql = {
> +        enable = true;
> +        ensureDatabases = [ cfg.databaseName ];
> +        authentication = lib.mkOverride 51 ''

Since Unix sockets are now used, I was able to remove two of the lines.

This one is still needed though, because the default value of `peer` that PostgreSQL uses for `auth-method` would prevent the `authenticator` user (which does not exist as a system user) from connecting, which PostgREST needs:
> The authenticator role is used to connect to the database and should be configured to have very limited access. It is a chameleon whose job is to "become" other users in order to serve authenticated HTTP requests.
```nix
authentication = pkgs.lib.mkOverride 11 ''
  #type database  DBuser  auth-method
  local all       all     trust
'';
```
