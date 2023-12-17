From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added postgres user password option
Date: Sun, 17 Dec 2023 00:25:15 +0000
Message-ID: <274837.rc1428976285@nixpkgs.nixlore.dev>
In-Reply-To: <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
References: <274837@nixpkgs.nixlore.dev> <274837.patch.70b5a8725cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274837#discussion_r1428976285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -597,12 +603,26 @@ in
> [...]
> +                    (user.ensurePasswordFile != null)
> +                    ''
> +                      $PSQL -tA <<'EOF'
> +                        DO $$
> +                        DECLARE password TEXT;
> +                        BEGIN
> +                          password := trim(both from replace(pg_read_file('${user.ensurePasswordFile}'), E'\n', '''));
> +                          EXECUTE format('ALTER ROLE ${user.name} WITH PASSWORD '''%s''';', password);

Do you know what happens here if the file is not readable or missing? Is that just ignored? Does the script abort?
