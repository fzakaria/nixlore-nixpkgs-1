From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] percona: restructure releases according to upstream release policy
Date: Thu, 16 May 2024 17:07:13 +0000
Message-ID: <309953.rc1603742390@nixpkgs.nixlore.dev>
In-Reply-To: <309953.rc1603073328@nixpkgs.nixlore.dev>
References: <309953@nixpkgs.nixlore.dev> <309953.rc1603073328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309953#discussion_r1603742390
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -960,6 +960,8 @@ mapAliases ({
>    pdf2xml = throw "'pdf2xml' was removed: abandoned for years."; # Added 2023-10-22
>    peach = asouldocs; # Added 2022-08-28
>    pentablet-driver = xp-pen-g430-driver; # Added 2022-06-23
> +  percona-server_8_0 = percona-server_lts; # Added 2024-05-07
> +  percona-xtrabackup_8_0 = percona-xtrabackup_lts; # Added 2024-05-07

Yes, the main question is whether we want to keep version-specific aliases for specific LTS versions.
I've seen that for Oracle MySQL there are currently two LTS versions supported in parallel, 8.0 and 8.4. Let's see how Percona might handle this, then we might even turn the aliasing around, package both 8_0 and 8_4 in parallel, and let `percona_lts` be the alias to one of them that stays stable throughout a release cycle.
