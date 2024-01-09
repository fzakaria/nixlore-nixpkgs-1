From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: fix clipboard sync by patching chansrv
Date: Tue, 09 Jan 2024 13:02:42 +0000
Message-ID: <278541.rc1446066011@nixpkgs.nixlore.dev>
In-Reply-To: <278541.rc1445258060@nixpkgs.nixlore.dev>
References: <278541@nixpkgs.nixlore.dev> <278541.rc1445258060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278541#discussion_r1446066011
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
> @@ -179,8 +179,21 @@ index 8fa34aea..da94cf95 100644
> [...]
> +--- a/sesman/chansrv/chansrv.c
> ++++ b/sesman/chansrv/chansrv.c
> +@@ -1706,7 +1706,7 @@ main(int argc, char **argv)
> +     /*
> +      * The user is unable at present to override the sysadmin-provided
> +      * sesman.ini location */
> +-    config_path = XRDP_CFG_PATH "/sesman.ini";
> ++    config_path = argv[2];

If the arguments change, we will have merge conflicts with this patch anyway. The rest of the patch is written around passing an extra argument with the config location, I don't think it makes sense do things differently here.
