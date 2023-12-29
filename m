From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 18:57:28 +0000
Message-ID: <276496.rc1438374310@nixpkgs.nixlore.dev>
In-Reply-To: <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.patch.7ead602f9376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438374310
X-GitHub-Login: Ma27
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

What we should do here though is to return a 404 on stuff that shouldn't be served, i.e. `bin`/`COPYING`/etc.. See also https://wiki.archlinux.org/title/Roundcube.
