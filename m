From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 14:22:30 +0000
Message-ID: <287497.rc1486252330@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1486244992@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1486244992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1486252330
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "one-click-backup";
> +  version = "1.2.2.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "dev-nis";
> +    repo = "nis-one-click-backup-qt";
> +    rev = finalAttrs.version;
> +    hash = "sha256-JbgmfKEpKRj/ph8dkW0IRulmAhk6Dwv/1Z4j3hUgPXk=";

It doesn't complain because that hash is still present on your system, from a previous/different build. Hash exists -> no need to build, just use what it points at.

Try building `one-click-backup.src` with `--check`, that should fail.
