From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.8.1 -> 2.10.0
Date: Tue, 09 Jul 2024 23:45:10 +0000
Message-ID: <325704.rc1671361867@nixpkgs.nixlore.dev>
In-Reply-To: <325704.rc1671288584@nixpkgs.nixlore.dev>
References: <325704@nixpkgs.nixlore.dev> <325704.rc1671288584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325704#discussion_r1671361867
X-GitHub-Login: therishidesai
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

Copied this from the previous patches for atop so not entirely sure the behavior here
