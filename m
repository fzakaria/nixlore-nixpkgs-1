From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 01 Feb 2025 12:55:56 +0000
Message-ID: <365218.rc1938271795@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934325284@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934325284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1938271795
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "archtika";
> +      description = "Group under which archtika runs.";
> +    };
> +
> +    databaseName = mkOption {

So I looked again, and this should not be necessary for my module.

The default value for PostgreSQL's Unix socket `auth-method` is `peer`, which requires the system username to match the database username. In my module, however, the local `auth-method` is set to `trust`, which is not as secure, but should still be fine for local auth. See below for why this is necessary:

> Since Unix sockets are now used, I was able to remove two of the lines.
> 
> This one is still needed though, because the default value of `peer` that PostgreSQL uses for `auth-method` would prevent the `authenticator` user (which does not exist as a system user) from connecting, which PostgREST needs:
> 
> > The authenticator role is used to connect to the database and should be configured to have very limited access. It is a chameleon whose job is to "become" other users in order to serve authenticated HTTP requests.
> 
> ```nix
> authentication = pkgs.lib.mkOverride 11 ''
>   #type database  DBuser  auth-method
>   local all       all     trust
> '';
> ```

The database migration is run as the regular `postgres` user, and the PostgREST API then uses the `authenticator` role, which is required (see docs: https://docs.postgrest.org/en/v12/references/auth.html).

So most of this is in line with the PostgREST recommendations, which require this module setup.

What I think is a bit less ideal is that I enable this setting for all databases, I could adjust the rules so that this is only enforced for the database that archtika is using, something like this:

```nix
authentication = pkgs.lib.mkOverride 11 ''
  #type database  DBuser  auth-method
  local ${cfg.databaseName}       all     trust
'';
```

This way, any other modules someone may have enabled on their server will still default to their preferred settings, and this is only enforced for the archtika module because it is necessary. I would make this last change if you agree.
