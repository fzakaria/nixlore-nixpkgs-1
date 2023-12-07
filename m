From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enscript: use system getopt for all builds; fix darwin
Date: Thu, 07 Dec 2023 02:45:57 +0000
Message-ID: <271830.rc1418243730@nixpkgs.nixlore.dev>
In-Reply-To: <271830.rc1417978421@nixpkgs.nixlore.dev>
References: <271830@nixpkgs.nixlore.dev> <271830.rc1417978421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271830#discussion_r1418243730
X-GitHub-Login: pbsds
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

It makes the patch self contained yes, but adding ~1400 lines of code is not IMO worth it. Consider asserting that the files remain unchanged with something like this in postPatch:

```bash
test "$(sha256sum "the-file-in-question" | cut -d' ' -f1)" = "03127f8b3bc73ec1f921557131ee3ecd4e431191948970677d674b4acc99c4fe"
```
