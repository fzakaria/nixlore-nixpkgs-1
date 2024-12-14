From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 21:05:25 +0000
Message-ID: <365218.rc1885388839@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1885364608@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1885364608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885388839
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,312 @@
> [...]
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d /var/www 0755 root root -"
> +      "d /var/www/archtika-websites 0770 ${cfg.user} ${cfg.group} -"
> +    ];
> +
> +    systemd.services.archtika-api = {

I may have misinterpreted your question, but when using the module, two hardened systemd services are automatically set up for the REST API and the web application, so the application will run long term.
