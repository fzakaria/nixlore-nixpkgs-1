From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sat, 30 Dec 2023 12:01:49 +0000
Message-ID: <276496.rc1438574451@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1438374310@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1438374310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438574451
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -142,26 +148,23 @@ in
> [...]
> -          forceSSL = mkDefault true;
> -          enableACME = mkDefault true;
> +          root = cfg.package;
>            locations."/" = {
> -            root = cfg.package;
>              index = "index.php";
>              extraConfig = ''
> -              location ~* \.php(/|$) {

> What we should do here though is to return a 404 on stuff that shouldn't be served, i.e. `bin`/`COPYING`/etc.. See also https://wiki.archlinux.org/title/Roundcube.

Update.
