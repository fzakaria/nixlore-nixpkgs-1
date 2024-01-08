From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: fix clipboard sync by patching chansrv
Date: Mon, 08 Jan 2024 19:53:19 +0000
Message-ID: <278541.rc1445258060@nixpkgs.nixlore.dev>
In-Reply-To: <278541.patch.481d3df886cd@nixpkgs.nixlore.dev>
References: <278541@nixpkgs.nixlore.dev> <278541.patch.481d3df886cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278541#discussion_r1445258060
X-GitHub-Login: lucasew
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

Isn't it better to pass the value as an environment variable?

That way we can easily override it on units without a probable risk of having to workaround stuff to maintain CLI compatibility. It's simpler.
