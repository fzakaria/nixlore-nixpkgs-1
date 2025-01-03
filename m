From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 03 Jan 2025 17:35:08 +0000
Message-ID: <365218.rc1902012634@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1901459752@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1901459752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1902012634
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,309 @@
> [...]
> +      '';
> +    };
> +
> +    services.postgresql = {
> +      enable = true;
> +      package = pkgs.postgresql_16;
> +      ensureDatabases = [ cfg.databaseName ];
> +      authentication = lib.mkOverride 51 ''

I removed the `package` line because I can just use the generic `postgresql` package, which is the default, as you pointed out elsewhere.

The `ensureDatabases` attribute is used because I am not creating the database elsewhere in my application with a `CREATE DATABASE` statement.

Finally, for the `authentication` attribute, yes, the default looks pretty similar, but I trust all the columns since no passwords need to be provided for the users on local connections:

| TYPE  | DATABASE | USER | ADDRESS | DEFAULT METHOD | APPLIED METHOD |
|--------|-----------|------|----------|----------------|-------------|
| local  | all       | all  |          | peer           | trust       |
| host   | all       | all  | 127.0.0.1/32 | scram-sha-256 | trust    |
| host   | all       | all  | ::1/128   | scram-sha-256  | trust      |
