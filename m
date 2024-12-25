From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Wed, 25 Dec 2024 04:14:46 +0000
Message-ID: <367248.rc1897089548@nixpkgs.nixlore.dev>
In-Reply-To: <367248.r2522314476@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.r2522314476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1897089548
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/wrapper.patch b/pkgs/by-name/im/imager/wrapper.patch
> @@ -0,0 +1,20 @@
> +diff --new-file -r -u gildas-src-feb17d.orig/admin/wrapper.sh gildas-src-feb17d/admin/wrapper.sh
> +--- gildas-src-feb17d.orig/admin/wrapper.sh	1970-01-01 01:00:00.000000000 +0100
> ++++ gildas-src-feb17d/admin/wrapper.sh	2017-05-18 21:00:01.660778782 +0200
> +@@ -0,0 +1,16 @@
> ++#!/bin/sh -e
> ++
> ++export GAG_ROOT_DIR="%%OUT%%"

Use `substituteAll`/`replaceVars`/`--subst-var(-by)`-compatible variable placeholders
```suggestion
+export GAG_ROOT_DIR="@out@"
```
