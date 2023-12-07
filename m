From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enscript: use system getopt for all builds; fix darwin
Date: Thu, 07 Dec 2023 03:36:59 +0000
Message-ID: <271830.rc1418269088@nixpkgs.nixlore.dev>
In-Reply-To: <271830.rc1417978421@nixpkgs.nixlore.dev>
References: <271830@nixpkgs.nixlore.dev> <271830.rc1417978421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271830#discussion_r1418269088
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/enscript/0001-use-system-getopt.patch b/pkgs/tools/text/enscript/0001-use-system-getopt.patch
> @@ -0,0 +1,1412 @@
> [...]
> ++noinst_HEADERS = regex.h xalloc.h
> + EXTRA_DIST = ChangeLog.old strerror.c memmove.c memcpy.c strtol.c	\
> + 	strtoul.c gettext.h
> +
> +diff --git a/compat/getopt.c b/compat/getopt.c
> +deleted file mode 100644
> +index 752f28a..0000000
> +--- a/compat/getopt.c

i disagree but changed the code to just remove the conflicting header in the postPatch. that seems like the simplest option that i hope will satisfy everyone.
