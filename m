From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Fri, 31 Jan 2025 17:32:21 +0000
Message-ID: <365218.rc1937652583@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934330467@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934330467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1937652583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +        environment = {
> +          REGISTRATION_IS_DISABLED = toString cfg.settings.disableRegistration;
> +          BODY_SIZE_LIMIT = "10M";
> +          ORIGIN = "https://${cfg.domain}";
> +          PORT = toString cfg.webAppPort;
> +        };
> +
> +        script = "${pkgs.nodejs_22}/bin/node ${cfg.package}/web-app";

Interesting 🤔 I thought web-app was a script, not a directory.
