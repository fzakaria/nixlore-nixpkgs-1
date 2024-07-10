From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.8.1 -> 2.10.0
Date: Wed, 10 Jul 2024 16:46:03 +0000
Message-ID: <325704.rc1672648657@nixpkgs.nixlore.dev>
In-Reply-To: <325704.rc1671288584@nixpkgs.nixlore.dev>
References: <325704@nixpkgs.nixlore.dev> <325704.rc1671288584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325704#discussion_r1672648657
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/atop.service.patch b/pkgs/os-specific/linux/atop/atop.service.patch
> @@ -1,10 +1,17 @@
> [...]
> - Environment=LOGPATH=/var/log/atop
> +@@ -8,10 +8,11 @@ Environment="LOGOPTS="
> + Environment="LOGINTERVAL=600"
> + Environment="LOGGENERATIONS=28"
> + Environment="LOGPATH=/var/log/atop"
>  -EnvironmentFile=/etc/default/atop
>  +EnvironmentFile=-/etc/default/atop
> + ExecStartPre=/bin/sh -c 'test -d "${LOGPATH}" || mkdir -p "${LOGPATH}"'

I don't think previous patches for `atop` contained any instance of `test -d`. And you are adding this line while the same functionality was already added by the same patch before your changes.
