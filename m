From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] miniupnpc: 2.2.7 -> 2.2.8, again
Date: Fri, 12 Jul 2024 07:16:07 +0000
Message-ID: <326402.rc1675423055@nixpkgs.nixlore.dev>
In-Reply-To: <326402.rc1675365483@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev> <326402.rc1675365483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402#discussion_r1675423055
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
> @@ -8,38 +8,47 @@
> [...]
> +  strictDeps = true;
> +
>    # SSL requires libevent at 2.1 with ssl support
>    configureFlags = [ "--disable-ssl" ];
>  
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };

Honestly, it’s never been clear to me exactly where `nixpkgs-update` will update from. I know the main source is Repology, but that it can maybe also do GitHub releases? In this case though the newer releases are just tags and there are no corresponding GitHub releases. This at least lets `maintainers/script/update.nix` work where it doesn’t otherwise.

I asked about best practices [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$UZm4T96zi4OSr7IUL9sq9Rot3olVYz7j50o33R2bU5E?via=lossy.network&via=matrix.org&via=nixos.dev) recently but there wasn’t really any answer. There has been some talk about either making `nix-update-script` the default, or doing a mass addition of it; see https://github.com/NixOS/nixpkgs/pull/325074.
