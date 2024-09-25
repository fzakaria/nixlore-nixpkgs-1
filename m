From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Wed, 25 Sep 2024 21:02:35 +0000
Message-ID: <344039.rc1775989657@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1775986344@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1775986344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1775989657
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,66 @@
> [...]
> +      if [[ -d "$out${postgresql}" ]]; then
> +          cp -arlt "$out" "$out${postgresql}"/*
> +          rm -r "$out${postgresql}"
> +      fi
> +
> +      if [[ -d "$out${postgresql.dev}" ]]; then
> +          mkdir -p "''${dev:-$out}"
> +          cp -arlt "''${dev:-$out}" "$out${postgresql.dev}"/*

What's the reason for using `-t` rather than putting the target dir last (after the glob for the sources)? Is `-t` common/known enough that readers will recognize it (I had to look it up), or would it be better to use the "long" option `--target-directory`?
