From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 17:02:27 +0000
Message-ID: <337109.rc1744138808@nixpkgs.nixlore.dev>
In-Reply-To: <337109.rc1744025903@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.rc1744025903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744138808
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +in
> +{
> +  meta = {
> +    doc = ./qbittorrent-nox.md;
> +    maintainers = with lib.maintainers; [ redhawk ];
> +  };
> +
> +  options.services.qbittorrent-nox = {

I'm not saying you can (though I think it'd be easier than you might think, on Xorg you probably just need to import the `DISPLAY` env variable)

My point is this service is to used to run/host qBittorent. That it is running the `-nox` package is an implementation detail, and should _not_ be surfaced in the service name.
