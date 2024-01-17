From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Wed, 17 Jan 2024 20:27:26 +0000
Message-ID: <274837.rc1456442127@nixpkgs.nixlore.dev>
In-Reply-To: <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev> <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#discussion_r1456442127
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -597,12 +605,24 @@ in
> [...]
> +
> +                  ensureUserPasswords = lib.optionalString (user.ensurePasswordFile != null) ''
> +                    $PSQL -tA <<'EOF'
> +                      DO $$
> +                      DECLARE password TEXT;
> +                      BEGIN
> +                        password := trim(both from replace(pg_read_file('${user.ensurePasswordFile}'), E'\n', '''));
> +                        EXECUTE format('ALTER ROLE ${user.name} WITH PASSWORD '''%s''';', password);

Will this appear in some kind of query log in some cases?
Also, this won't work if the password contains quotes, correct?
