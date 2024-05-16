From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] percona: restructure releases according to upstream release policy
Date: Thu, 16 May 2024 10:19:45 +0000
Message-ID: <309953.rc1603073328@nixpkgs.nixlore.dev>
In-Reply-To: <309953.patch.52506a2744f3@nixpkgs.nixlore.dev>
References: <309953@nixpkgs.nixlore.dev> <309953.patch.52506a2744f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309953#discussion_r1603073328
X-GitHub-Login: Ma27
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

This seems a little dangerous: when we bump lts to 8.4, we'll must not forget to fix this, otherwise people will end up with percon 8.4 even though their config "says" 8.0.
<del>Assuming we get this into 24.05, we should prepare a follow-up PR that replaces the aliases with a `throw` that will go into master after branchoff.</del>

I think this is OK to go into 24.05 given that this isn't a breaking change (with the compat aliases). We should replace the aliases with a throw after branchoff on master though.
