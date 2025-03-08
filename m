From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sat, 08 Mar 2025 17:47:28 +0000
Message-ID: <384912.rc1986124081@nixpkgs.nixlore.dev>
In-Reply-To: <384912.patch.b5b947faefc2@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.patch.b5b947faefc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986124081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -2,16 +2,21 @@
> [...]
>    SDL,
>    autoreconfHook,
>    autoconf-archive,
>    glib,
>    pkg-config,
> +  fullVariant ? false,
> +  withLvTool ? fullVariant,
> +  withExamples ? fullVariant,

It would be simpler to just have the 2 flags and turn them both on in the full variant but if the examples are not even installed then it is kinda useless to compile them and if the lv-tools are not functional at all, why do we have an option for them?
