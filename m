From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Tue, 11 Jun 2024 19:14:19 +0000
Message-ID: <318188.rc1635364606@nixpkgs.nixlore.dev>
In-Reply-To: <318188.rc1634751910@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev> <318188.rc1634751910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#discussion_r1635364606
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/geoserver.nix b/nixos/modules/services/web-apps/geoserver.nix
> @@ -0,0 +1,76 @@
> [...]
> +      environment = {
> +        GEOSERVER_HOME = "${cfg.package}/share/geoserver";
> +        GEOSERVER_DATA_DIR = "${cfg.datadir}";
> +        JAVA_OPTS = "${cfg.jvmOpts}";
> +      };
> +
> +      serviceConfig = {
> +        User = cfg.user;

Ah, I considered both but refrained from it because I thought people might want to copy stuff into the data dir.
But fine with me, I'll adapt the service.
