From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:14:55 +0000
Message-ID: <387158.rc2717346679@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717346679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,39 +3,200 @@
> [...]
> +    boca # Required for freac
> +    smooth # Required for boca
>      systemd
>      wrapGAppsHook3
> +
> +    curl
> +    gnome-icon-theme
> +    openssl

That looks a bit wrong to me. libraries go to buildInputs, gnome-icon-theme probably does not need to be listed here at all. I think only wrapGAppsHook3 is really necessary here.
