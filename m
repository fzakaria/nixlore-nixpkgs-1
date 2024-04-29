From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clatd: add module and test
Date: Mon, 29 Apr 2024 00:03:43 +0000
Message-ID: <305844.rc1582443324@nixpkgs.nixlore.dev>
In-Reply-To: <305844.patch.0c42398c9df8@nixpkgs.nixlore.dev>
References: <305844@nixpkgs.nixlore.dev> <305844.patch.0c42398c9df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305844#discussion_r1582443324
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
> @@ -0,0 +1,80 @@
> [...]
> +      description = "464XLAT CLAT daemon";
> +      documentation = [ "man:clatd(8)" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/clatd -c ${configFile}";
> +        StartLimitIntervalSec = 0;

This needs to be under `unitConfig`, or we can use [this](https://search.nixos.org/options?channel=unstable&show=systemd.user.services.%3Cname%3E.startLimitIntervalSec&from=0&size=50&sort=relevance&type=packages&query=startlimit) option
