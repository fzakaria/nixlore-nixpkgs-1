From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Don't propagate $TZDIR into sandbox
Date: Sun, 22 Sep 2024 18:42:40 +0000
Message-ID: <343704.rc1770612034@nixpkgs.nixlore.dev>
In-Reply-To: <343704.rc1770605734@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev> <343704.rc1770605734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704#discussion_r1770612034
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/unset-env-vars.patch b/pkgs/by-name/fl/flatpak/unset-env-vars.patch
> @@ -1,12 +1,12 @@
> [...]
>  +++ b/common/flatpak-run.c
> -@@ -571,6 +571,7 @@ static const ExportData default_exports[] = {
> +@@ -571,6 +571,8 @@ static const ExportData default_exports[] = {
>     {"XKB_CONFIG_ROOT", NULL},
>     {"GIO_EXTRA_MODULES", NULL},
>     {"GDK_BACKEND", NULL},
>  +  {"GDK_PIXBUF_MODULE_FILE", NULL},
> ++  {"TZDIR", NULL},

It is my understanding it will go into the 1.15.X releases until 1.16 is released, which is when both this and the patches can be removed. Until then I think this works fine. It fixes the problem
