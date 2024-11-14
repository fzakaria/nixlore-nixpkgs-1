From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 13:35:06 +0000
Message-ID: <355785.rc1842232190@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841997371@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841997371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842232190
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)

> PrivateTmp=
> Takes a boolean argument. If true, sets up a new file system namespace for the executed processes and mounts private /tmp/ and /var/tmp/ directories inside it that are not shared by processes outside of the namespace. This is useful to secure access to temporary files of the process, but makes sharing between processes via /tmp/ or /var/tmp/ impossible. **If true, all temporary files created by a service in these directories will be removed after the service is stopped.**

[(source)](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#)

So yeah, that’s actually not needed
