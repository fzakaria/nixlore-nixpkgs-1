From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix webui if no custom webui is specified
Date: Fri, 05 Jan 2024 18:53:28 +0000
Message-ID: <278975.rc1443267396@nixpkgs.nixlore.dev>
In-Reply-To: <278975.patch.82723d049447@nixpkgs.nixlore.dev>
References: <278975@nixpkgs.nixlore.dev> <278975.patch.82723d049447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278975#discussion_r1443267396
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -288,13 +288,14 @@ in
> [...]
>      systemd.services.transmission = {
>        description = "Transmission BitTorrent Service";
>        after = [ "network.target" ] ++ optional apparmor.enable "apparmor.service";
>        requires = optional apparmor.enable "apparmor.service";
>        wantedBy = [ "multi-user.target" ];
>        environment.CURL_CA_BUNDLE = etc."ssl/certs/ca-certificates.crt".source;
> -      environment.TRANSMISSION_WEB_HOME = lib.optionalString (cfg.webHome != null) cfg.webHome;
> +      environment.TRANSMISSION_WEB_HOME = cfg.webHome;

Suggestion: what if you used `lib.mkIf` instead of `lib.optionalString`? That would avoid having to change the `default` (which would need a `defaultText`).
