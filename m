From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 10:51:14 +0000
Message-ID: <400157.rc2052254822@nixpkgs.nixlore.dev>
In-Reply-To: <400157.rc2052111309@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.rc2052111309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052254822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna-renderer/package.nix b/pkgs/by-name/dl/dleyna-renderer/package.nix
> @@ -1,76 +0,0 @@
> [...]
> -    gssdp
> -    gupnp
> -    gupnp-av
> -    gupnp-dlna
> -    libsoup_2_4
> -  ];
> -
> -  preFixup = ''

Looks like it indeed is not (I introduced it to find `dleyna-connector-dbus` but nowadays it is part of the same package):

https://gitlab.gnome.org/World/dLeyna/-/blob/d20a8f008ad39f1d0bfe274295deececebeb24de/libdleyna/core/connector-mgr.c#L46
https://gitlab.gnome.org/World/dLeyna/-/blob/d20a8f008ad39f1d0bfe274295deececebeb24de/libdleyna/core/meson.build#L44
https://gitlab.gnome.org/World/dLeyna/-/blob/d20a8f008ad39f1d0bfe274295deececebeb24de/libdleyna/core/meson.build#L1

I guess that means we can drop the setup hook as well, as it will always use the hardcoded path.
