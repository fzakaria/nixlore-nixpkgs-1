From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Tue, 26 Nov 2024 10:14:37 +0000
Message-ID: <350085.rc1858197342@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1857882751@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1857882751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1858197342
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -310,8 +313,11 @@ in
>        after = [ "network.target" ] ++ optional apparmor.enable "apparmor.service";
>        requires = optional apparmor.enable "apparmor.service";
>        wantedBy = [ "multi-user.target" ];
> -      environment.CURL_CA_BUNDLE = etc."ssl/certs/ca-certificates.crt".source;
> -      environment.TRANSMISSION_WEB_HOME = lib.mkIf (cfg.webHome != null) cfg.webHome;
> +
> +      environment = {
> +        CURL_CA_BUNDLE = etc."ssl/certs/ca-certificates.crt".source;

If you search for that paths in nixpkgs there are over 120 things referencing it, so I'm pretty sure it's the standard to do this
