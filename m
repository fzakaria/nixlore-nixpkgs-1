From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Wed, 03 Jan 2024 17:27:04 +0000
Message-ID: <276527.rc1440706470@nixpkgs.nixlore.dev>
In-Reply-To: <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev> <276527.patch.ca5ddcf466e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#discussion_r1440706470
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -41,6 +44,25 @@ in
> [...]
> +          manual page index caches. {option}`documentation.man.generateCaches`
> +          should be enabled to allow cache generation. This list will only
> +          include the paths to manpages installed in the system configuration,
> +          i. e. /run/current-system/sw/share/man. By default,
> +          {manpage}`makewhatis(8)` creates a database in each directory using
> +          the files `mansection/[arch/]title.section` and
> +          `catsection/[arch/]title.0` in it. If a directory contains no manual
> +          pages, no database is created in that directory.

```suggestion
          pages, no database is created in that directory.
          This option only needs to be set manually if extra paths should be indexed
          or `manPath` (or equivalent settings) contains paths that can't be indexed.
```
