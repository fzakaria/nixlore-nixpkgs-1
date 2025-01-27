From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Mon, 27 Jan 2025 13:52:05 +0000
Message-ID: <367496.rc1930563475@nixpkgs.nixlore.dev>
In-Reply-To: <367496.rc1917287578@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.rc1917287578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1930563475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -335,8 +341,6 @@ in
>        environment = env;
>  
>        preStart = ''
> -        ln -sf ${manage} ${cfg.dataDir}/paperless-manage

> How about keeping the symlink to ` ${cfg.dataDir}/paperless-manage`?

It is pretty none standard to have a random management tool in the /var/lib directory.

> Without this, user scripts and services can only access manage via the global PATH environment.

or via ``/run/current-system/sw/bin/paperless-manage directly``

> Before symlinking, the paperless module had a read-only option manage.

I don't think we necessarily need this.
