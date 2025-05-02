From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Iotools: fix werror + add psb_status package
Date: Fri, 02 May 2025 19:16:55 +0000
Message-ID: <401975.rc2072047211@nixpkgs.nixlore.dev>
In-Reply-To: <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
References: <401975@nixpkgs.nixlore.dev> <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401975#discussion_r2072047211
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iotools/001-fix-werror-in-sprintf.patch b/pkgs/by-name/io/iotools/001-fix-werror-in-sprintf.patch
> @@ -0,0 +1,13 @@
> +diff --git a/commands.c b/commands.c
> +index a83f1d5..b3f217a 100644
> +--- a/commands.c
> ++++ b/commands.c
> +@@ -152,1 +152,7 @@ build_symlink_name(const char *path_to_bin, const struct cmd_info *cmd)
> +-	snprintf(link_name, FILENAME_MAX, "%s/%s", path_to_bin, cmd->name);
> ++	int result = snprintf(link_name, FILENAME_MAX, "%s/%s", path_to_bin, cmd->name);

Since this is a path, shouldn't it be `PATH_MAX`? `FILENAME_MAX` is limited to `256` characters which may cause a buffer overflow :thinking:
