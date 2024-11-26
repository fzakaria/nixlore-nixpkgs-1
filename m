From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Tue, 26 Nov 2024 08:48:22 +0000
Message-ID: <350085.rc1858059789@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1857882751@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1857882751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1858059789
X-GitHub-Login: l0b0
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

I mean, I don't think there's any guarantee that there'll be anything at `/etc/ssl/certs/ca-certificates.crt`, though, right? Not unless *something* installs `cacert`.
