From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:43:10 +0000
Message-ID: <388463.rc2151940817@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151940817
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -0,0 +1,220 @@
> [...]
> +    ++ lib.optional withMySQL "--with-mysql"
> +    ++ lib.optional withPgSQL "--with-pgsql"
> +    ++ lib.optional withSQLite "--with-sqlite"
> +    ++ lib.optional withLua "--with-lua";
> +
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  meta = with lib; {

Please avoid unnecessarily wide `with` scopes:

```suggestion
  meta = {
```
